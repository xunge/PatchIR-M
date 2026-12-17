#include "patchirm/PatchIR.h"
#include "Matching.h"
#include "Representation.h"
#include "Serialization.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Verifier.h"
#include "llvm/Support/raw_ostream.h"
#include <algorithm>
#include <functional>
#include <map>
#include <set>
#include <sstream>
#include <stdexcept>
#include <tuple>
namespace patchirm {
using namespace llvm;
namespace {
std::string signature(Function &F) { return typeKey(F.getFunctionType()); }
std::string attributes(Function &F) {
  std::string R;
  raw_string_ostream OS(R);
  F.getAttributes().print(OS);
  OS << " cc=" << F.getCallingConv();
  return OS.str();
}
std::string label(const Value *V) {
  if (auto *I = dyn_cast<Instruction>(V)) {
    unsigned N = 0;
    for (auto &J : *I->getParent()) {
      if (&J == I)
        break;
      ++N;
    }
    unsigned B = 0;
    for (auto &BB : *I->getFunction()) {
      if (&BB == I->getParent())
        break;
      ++B;
    }
    return "b" + std::to_string(B) + ":i" + std::to_string(N);
  }
  if (auto *A = dyn_cast<Argument>(V))
    return "arg" + std::to_string(A->getArgNo());
  return operandText(V);
}
std::string blockLabel(const Value *V) {
  if (auto *I = dyn_cast<Instruction>(V)) {
    unsigned N = 0;
    for (auto &BB : *I->getFunction()) {
      if (&BB == I->getParent())
        break;
      ++N;
    }
    return "b" + std::to_string(N);
  }
  return "";
}
void record(Function &F, Function &After, FunctionMatch &M, DiffStats &S) {
  for (auto &K : M.values) {
    MatchDiagnostic D;
    D.function = F.getName().str();
    {
      raw_string_ostream X(D.beforeIR), Y(D.afterIR);
      K.second->print(X);
      K.first->print(Y);
    }
    D.kind = isa<Argument>(K.first) ? "argument" : "instruction";
    D.before = label(K.second);
    D.after = label(K.first);
    D.beforeBlock = blockLabel(K.second);
    D.afterBlock = blockLabel(K.first);
    D.reason = M.evidence.at(K.first).reason;
    D.score = M.evidence.at(K.first).score;
    D.typeCompatible =
        typeKey(K.first->getType()) == typeKey(K.second->getType());
    if (auto *YP = dyn_cast<PHINode>(K.first)) {
      auto *XP = cast<PHINode>(K.second);
      for (unsigned n = 0; n < YP->getNumIncomingValues(); ++n) {
        auto T = M.blocks.find(YP->getIncomingBlock(n));
        if (T == M.blocks.end()) {
          ++D.operandUnknown;
          continue;
        }
        bool Found = false, Agree = false, Known = false;
        for (unsigned j = 0; j < XP->getNumIncomingValues(); ++j)
          if (XP->getIncomingBlock(j) == T->second) {
            Found = true;
            auto *XV = XP->getIncomingValue(j), *YV = YP->getIncomingValue(n);
            auto V = M.values.find(YV);
            if (isa<Constant>(XV) && isa<Constant>(YV)) {
              Known = true;
              Agree |= operandText(XV) == operandText(YV);
            } else if (V != M.values.end()) {
              Known = true;
              Agree |= V->second == XV;
            }
          }
        if (Agree)
          ++D.operandAgreements;
        else if (!Found || Known)
          ++D.operandConflicts;
        else
          ++D.operandUnknown;
      }
      S.diagnostics.push_back(D);
      continue;
    }
    if (auto *Y = dyn_cast<Instruction>(K.first))
      if (auto *X = dyn_cast<Instruction>(K.second))
        for (unsigned n = 0;
             n < std::min(X->getNumOperands(), Y->getNumOperands()); ++n) {
          auto *XV = X->getOperand(n), *YV = Y->getOperand(n);
          if (isa<BasicBlock>(XV) && isa<BasicBlock>(YV)) {
            auto T = M.blocks.find(cast<BasicBlock>(YV));
            if (T == M.blocks.end())
              ++D.operandUnknown;
            else if (T->second == XV)
              ++D.operandAgreements;
            else
              ++D.operandConflicts;
          } else if (isa<Constant>(XV) && isa<Constant>(YV)) {
            if (operandText(XV) == operandText(YV))
              ++D.operandAgreements;
            else
              ++D.operandConflicts;
          } else {
            auto T = M.values.find(YV);
            if (T == M.values.end())
              ++D.operandUnknown;
            else if (T->second == XV)
              ++D.operandAgreements;
            else
              ++D.operandConflicts;
          }
        }
    S.diagnostics.push_back(D);
  }
  std::set<const Value *> Paired;
  for (auto &K : M.values)
    Paired.insert(K.second);
  for (auto &BB : F)
    for (auto &I : BB)
      if (!Paired.count(&I)) {
        MatchDiagnostic D;
        D.function = F.getName().str();
        D.kind = "unmatched-before";
        D.before = label(&I);
        D.beforeBlock = blockLabel(&I);
        D.reason = "no-unambiguous-compatible-candidate";
        S.diagnostics.push_back(D);
      }
  for (auto &BB : After)
    for (auto &I : BB)
      if (!M.values.count(&I)) {
        MatchDiagnostic D;
        D.function = F.getName().str();
        D.kind = "unmatched-after";
        D.after = label(&I);
        D.afterBlock = blockLabel(&I);
        D.reason = "no-unambiguous-compatible-candidate";
        S.diagnostics.push_back(D);
      }
  for (auto &K : M.blocks) {
    MatchDiagnostic D;
    D.function = F.getName().str();
    D.kind = "block";
    D.before = blockLabel(K.second->getTerminator());
    D.after = blockLabel(K.first->getTerminator());
    D.reason = "anchor-or-cfg-global-assignment";
    S.diagnostics.push_back(D);
  }
  for (auto &K : M.regions) {
    MatchDiagnostic D;
    D.function = F.getName().str();
    D.kind = "region";
    D.before = blockLabel(K.first->getTerminator());
    D.after = blockLabel(K.second->getTerminator());
    D.reason = "cross-block-instruction-membership";
    S.diagnostics.push_back(D);
  }
}
void applyNames(Function &A, Function &B, FunctionMatch &M) {
  nameBefore(A);
  std::map<const Value *, std::string> Names;
  std::set<std::string> Reserved;
  for (auto &X : A.args())
    Reserved.insert(X.getName().str());
  for (auto &BB : A)
    Reserved.insert(BB.getName().str());
  for (auto &K : M.values)
    if (K.second->hasName())
      Reserved.insert(K.second->getName().str());
  for (auto &K : M.values)
    if (!K.first->getType()->isVoidTy())
      Names[K.first] = K.second->getName().str();
  unsigned Next = A.size();
  for (auto &BB : B) {
    auto T = M.blocks.find(&BB);
    Names[&BB] = T == M.blocks.end() ? "bb" + std::to_string(Next++)
                                     : T->second->getName().str();
    Reserved.insert(Names[&BB]);
  }
  unsigned N = 0;
  auto Assign = [&](Value &V) {
    if (V.getType()->isVoidTy())
      return;
    if (!Names.count(&V)) {
      std::string S = V.hasName() ? V.getName().str() : "";
      if (S.empty() || Reserved.count(S) || StringRef(S).starts_with("bb"))
        do {
          S = "new" + std::to_string(N++);
        } while (Reserved.count(S));
      Names[&V] = S;
      Reserved.insert(S);
    }
  };
  for (auto &X : B.args())
    Assign(X);
  for (auto &BB : B)
    for (auto &I : BB)
      Assign(I);
  N = 0;
  for (auto &X : B.args())
    X.setName("patch.tmp.arg." + std::to_string(N++));
  for (auto &BB : B) {
    BB.setName("patch.tmp.block." + std::to_string(N++));
    for (auto &I : BB)
      if (!I.getType()->isVoidTy())
        I.setName("patch.tmp.inst." + std::to_string(N++));
  }
  for (auto &K : Names)
    const_cast<Value *>(K.first)->setName(K.second);
  sortPhi(A);
  sortPhi(B);
  if (verifyFunction(A, &errs()) || verifyFunction(B, &errs()))
    throw std::runtime_error("canonical naming failed LLVM Verifier");
}
std::string diffFunction(Function &A, Function &B, DiffStats &S,
                         const DiffOptions &O) {
  ++S.functionsCompared;
  auto M = matchFunction(A, B);
  S.blocksMatched += M.blocks.size();
  if (O.diagnostics)
    record(A, B, M, S);
  applyNames(A, B, M);
  Serializer AS(*A.getParent()), BS(*B.getParent());
  std::map<const Value *, const Value *> Reverse;
  for (auto &K : M.values)
    Reverse[K.second] = K.first;
  // Pure instruction placement is representation noise; memory/call ordering is
  // observable.
  std::set<const Instruction *> EffectMoved;
  auto Effect = [](const Instruction &I) {
    return I.mayReadOrWriteMemory() || I.mayHaveSideEffects();
  };
  for (auto &K : M.values)
    if (auto *Y = dyn_cast<Instruction>(K.first))
      if (auto *X = dyn_cast<Instruction>(K.second))
        if (Effect(*X) || Effect(*Y)) {
          auto T = M.blocks.find(Y->getParent());
          if (T == M.blocks.end() || T->second != X->getParent())
            EffectMoved.insert(Y);
        }
  for (auto &BP : M.blocks) {
    std::map<const Instruction *, unsigned> Position;
    unsigned N = 0;
    for (auto &I : *BP.second)
      if (Effect(I))
        Position[&I] = N++;
    std::vector<std::pair<const Instruction *, unsigned>> Seq;
    for (auto &I : *BP.first)
      if (Effect(I)) {
        auto T = M.values.find(&I);
        if (T != M.values.end())
          if (auto *X = dyn_cast<Instruction>(T->second))
            if (Position.count(X))
              Seq.emplace_back(&I, Position[X]);
      }
    unsigned Max = 0;
    bool First = true;
    for (auto &K : Seq) {
      if (!First && K.second < Max)
        EffectMoved.insert(K.first);
      Max = std::max(Max, K.second);
      First = false;
    }
    unsigned Min = ~0U;
    for (auto It = Seq.rbegin(); It != Seq.rend(); ++It) {
      if (It->second > Min)
        EffectMoved.insert(It->first);
      Min = std::min(Min, It->second);
    }
  }
  std::set<const Instruction *> Candidates, UsedInline;
  if (O.inlineExpressions)
    for (auto &BB : B)
      for (auto &I : BB)
        if (!M.values.count(&I) && I.hasOneUse() && !I.mayReadOrWriteMemory() &&
            !I.mayHaveSideEffects() && !I.hasMetadata() &&
            (isa<BinaryOperator>(I) || isa<GetElementPtrInst>(I) ||
             isa<CastInst>(I) || isa<CmpInst>(I) || isa<SelectInst>(I))) {
          auto *User = dyn_cast<Instruction>(*I.user_begin());
          if (User && User->getParent() == I.getParent())
            Candidates.insert(&I);
        }
  InlineRepresentation Compact(BS, Candidates, O.maxInlineDepth);
  std::map<const Instruction *, std::string> AfterText;
  for (auto &BB : B)
    for (auto &I : BB)
      if (!Candidates.count(&I))
        AfterText[&I] = Compact.instruction(I, UsedInline);
  for (auto &BB : B)
    for (auto &I : BB)
      if (!AfterText.count(&I)) {
        if (UsedInline.count(&I))
          AfterText[&I] = BS.instruction(I);
        else
          AfterText[&I] = Compact.instruction(I, UsedInline);
      }
  std::map<std::string, std::vector<std::string>> Lines;
  std::vector<std::string> Order;
  std::set<std::string> Seen;
  auto Add = [&](const BasicBlock *BB, char Mark, const std::string &Text) {
    auto N = BB->getName().str();
    if (Seen.insert(N).second)
      Order.push_back(N);
    Lines[N].push_back(std::string(1, Mark) + " " + Text);
  };
  for (auto &BB : A)
    for (auto &I : BB) {
      auto T = Reverse.find(&I);
      if (T == Reverse.end()) {
        ++S.instructionsDeleted;
        Add(&BB, '-', AS.instruction(I));
      } else {
        ++S.instructionsMatched;
        auto *J = cast<Instruction>(T->second);
        auto X = AS.instruction(I), Y = AfterText[J];
        if (X != Y || EffectMoved.count(J)) {
          ++S.instructionsModified;
          Add(&BB, '-', X);
          Add(&BB, '+', Y);
        }
      }
    }
  for (auto &BB : B)
    for (auto &I : BB)
      if (!M.values.count(&I)) {
        ++S.instructionsAdded;
        if (UsedInline.count(&I))
          ++S.expressionsInlined;
        else
          Add(&BB, '+', AfterText[&I]);
      }
  // Include unchanged context only when requested. Membership changes remain
  // invisible by default.
  if (O.context)
    for (auto &BB : A) {
      auto N = BB.getName().str();
      if (!Lines.count(N))
        continue;
      std::vector<Instruction *> V;
      for (auto &I : BB)
        V.push_back(&I);
      std::set<unsigned> Include;
      for (unsigned n = 0; n < V.size(); ++n) {
        auto T = Reverse.find(V[n]);
        bool Edit = T == Reverse.end() ||
                    AS.instruction(*V[n]) !=
                        BS.instruction(*cast<Instruction>(T->second));
        if (Edit)
          for (unsigned j = n > O.context ? n - O.context : 0;
               j < std::min<unsigned>(V.size(), n + O.context + 1); ++j)
            Include.insert(j);
      }
      for (auto n : Include) {
        auto T = Reverse.find(V[n]);
        if (T != Reverse.end() &&
            AS.instruction(*V[n]) ==
                BS.instruction(*cast<Instruction>(T->second)))
          Lines[N].push_back("  " + AS.instruction(*V[n]));
      }
    }
  std::string Body;
  if (signature(A) != signature(B))
    Body =
        "- signature " + signature(A) + "\n+ signature " + signature(B) + "\n";
  // Identical function types may still reorder same-typed parameters.
  if (signature(A) == signature(B)) {
    std::string X, Y;
    for (auto &Arg : A.args())
      X += operandText(&Arg) + ",";
    for (auto &Arg : B.args())
      Y += operandText(&Arg) + ",";
    if (X != Y)
      Body += "- parameters " + X + "\n+ parameters " + Y + "\n";
  }
  if (attributes(A) != attributes(B))
    Body += "- attributes " + attributes(A) + "\n+ attributes " +
            attributes(B) + "\n";
  for (auto &N : Order) {
    Body += "@@ " + N + "\n";
    for (auto &L : Lines[N])
      Body += L + "\n";
    Body += "\n";
  }
  return Body.empty() ? "" : "FUNC @" + A.getName().str() + "\n" + Body;
}
std::string full(Function &F, char Mark, DiffStats &S) {
  nameBefore(F);
  sortPhi(F);
  Serializer Render(*F.getParent());
  std::string R = "FUNC @" + F.getName().str() + "\n" + Mark +
                  (F.isDeclaration() ? " declare " : " define ") +
                  signature(F) + "\n";
  for (auto &BB : F) {
    R += "@@ " + BB.getName().str() + "\n";
    for (auto &I : BB) {
      R += std::string(1, Mark) + " " + Render.instruction(I) + "\n";
      if (Mark == '+')
        ++S.instructionsAdded;
      else
        ++S.instructionsDeleted;
    }
  }
  return R + "\n";
}
std::string globals(Module &A, Module &B, const DiffOptions &O) {
  Serializer AS(A), BS(B);
  auto AG = referencedGlobals(A, O.functions),
       BG = referencedGlobals(B, O.functions);
  std::set<std::string> Related;
  for (auto *G : AG)
    Related.insert(G->getName().str());
  for (auto *G : BG)
    Related.insert(G->getName().str());
  std::string R;
  if (A.getDataLayoutStr() != B.getDataLayoutStr())
    R = "MODULE\n- target datalayout = \"" + A.getDataLayoutStr() +
        "\"\n+ target datalayout = \"" + B.getDataLayoutStr() + "\"\n";
  if (A.getTargetTriple() != B.getTargetTriple()) {
    if (R.empty())
      R = "MODULE\n";
    R += "- target triple = \"" + A.getTargetTriple() +
         "\"\n+ target triple = \"" + B.getTargetTriple() + "\"\n";
  }
  for (auto &N : Related) {
    auto *X = A.getNamedGlobal(N), *Y = B.getNamedGlobal(N);
    std::string XS = X ? AS.global(*X) : "", YS = Y ? BS.global(*Y) : "";
    if (XS == YS)
      continue;
    if (R.empty())
      R = "MODULE\n";
    if (X)
      R += "- " + XS + "\n";
    if (Y)
      R += "+ " + YS + "\n";
  }
  // Types are already printed on uses. Module mode retains standalone
  // identified type changes.
  {
    std::map<std::string, std::string> X, Y;
    auto Types = [&](Module &M, const std::set<const GlobalVariable *> &G,
                     std::map<std::string, std::string> &Out) {
      std::set<Type *> Seen;
      std::function<void(Type *)> Visit = [&](Type *T) {
        if (!Seen.insert(T).second)
          return;
        if (auto *S = dyn_cast<StructType>(T))
          if (S->hasName())
            Out[S->getName().str()] = typeKey(S);
        for (auto *Sub : T->subtypes())
          Visit(Sub);
      };
      if (O.functions.empty()) {
        for (auto *T : M.getIdentifiedStructTypes())
          Visit(T);
      } else {
        for (auto &N : O.functions)
          if (auto *F = M.getFunction(N)) {
            Visit(F->getFunctionType());
            for (auto &BB : *F)
              for (auto &I : BB) {
                Visit(I.getType());
                for (auto &V : I.operands())
                  Visit(V->getType());
                if (auto *P = dyn_cast<GetElementPtrInst>(&I))
                  Visit(P->getSourceElementType());
                if (auto *P = dyn_cast<AllocaInst>(&I))
                  Visit(P->getAllocatedType());
              }
          }
        for (auto *P : G)
          Visit(P->getValueType());
      }
    };
    Types(A, AG, X);
    Types(B, BG, Y);
    std::set<std::string> N;
    for (auto &K : X)
      N.insert(K.first);
    for (auto &K : Y)
      N.insert(K.first);
    for (auto &K : N)
      if (X[K] != Y[K]) {
        if (R.empty())
          R = "MODULE\n";
        if (X.count(K) && !X[K].empty())
          R += "- " + X[K] + "\n";
        if (Y.count(K) && !Y[K].empty())
          R += "+ " + Y[K] + "\n";
      }
  }
  return R;
}
} // namespace
std::string generatePatchIR(Module &Before, Module &After, const DiffOptions &O,
                            DiffStats &S) {
  S = DiffStats{};
  if (verifyModule(Before, &errs()) || verifyModule(After, &errs()))
    throw std::runtime_error("PatchIR inputs must pass LLVM Verifier");
  auto A = CloneModule(Before), B = CloneModule(After);
  normalizeModule(*A);
  normalizeModule(*B);
  matchGlobalNames(*A, *B);
  std::string R = globals(*A, *B, O);
  std::set<std::string> Names;
  if (O.functions.empty()) {
    for (auto &F : *A)
      Names.insert(F.getName().str());
    for (auto &F : *B)
      Names.insert(F.getName().str());
  } else
    Names.insert(O.functions.begin(), O.functions.end());
  for (auto &N : Names) {
    auto *X = A->getFunction(N), *Y = B->getFunction(N);
    if (!X && !Y)
      continue;
    if (!X) {
      ++S.functionsAdded;
      R += full(*Y, '+', S);
      continue;
    }
    if (!Y) {
      ++S.functionsDeleted;
      R += full(*X, '-', S);
      continue;
    }
    if (X->isDeclaration() && Y->isDeclaration() &&
        signature(*X) == signature(*Y) && attributes(*X) != attributes(*Y)) {
      R += "FUNC @" + N + "\n- attributes " + attributes(*X) +
           "\n+ attributes " + attributes(*Y) + "\n\n";
      continue;
    }
    if (X->isDeclaration() || Y->isDeclaration()) {
      if (X->isDeclaration() == Y->isDeclaration() &&
          signature(*X) == signature(*Y) && attributes(*X) == attributes(*Y))
        continue;
      R += full(*X, '-', S) + full(*Y, '+', S);
      continue;
    }
    R += diffFunction(*X, *Y, S, O);
  }
  // Dependency declarations carry ABI/optimizer semantics without pulling in
  // callee bodies.
  if (!O.functions.empty()) {
    std::set<std::string> Deps;
    auto Collect = [&](Module &M) {
      std::set<const Value *> Seen;
      std::function<void(const Value *)> Visit = [&](const Value *V) {
        if (!Seen.insert(V).second)
          return;
        if (auto *F = dyn_cast<Function>(V)) {
          Deps.insert(F->getName().str());
          return;
        }
        if (auto *U = dyn_cast<User>(V))
          for (auto &O : U->operands())
            Visit(O);
      };
      for (auto &N : O.functions)
        if (auto *F = M.getFunction(N))
          for (auto &BB : *F)
            for (auto &I : BB)
              for (auto &V : I.operands())
                Visit(V);
    };
    Collect(*A);
    Collect(*B);
    for (auto &N : Deps)
      if (!Names.count(N)) {
        auto *X = A->getFunction(N), *Y = B->getFunction(N);
        if (!X || !Y || signature(*X) != signature(*Y) ||
            attributes(*X) != attributes(*Y)) {
          R += "FUNC @" + N + "\n";
          if (X)
            R += "- declare " + signature(*X) + " " + attributes(*X) + "\n";
          if (Y)
            R += "+ declare " + signature(*Y) + " " + attributes(*Y) + "\n";
          R += "\n";
        }
      }
  }
  std::sort(S.diagnostics.begin(), S.diagnostics.end(),
            [](const auto &X, const auto &Y) {
              return std::tie(X.function, X.kind, X.before, X.after) <
                     std::tie(Y.function, Y.kind, Y.before, Y.after);
            });
  return R;
}
std::string diagnosticsToJSON(const DiffStats &S) {
  std::string R = "{\"version\":2,\"pairs\":[";
  bool First = true;
  for (auto &D : S.diagnostics) {
    if (!First)
      R += ",";
    First = false;
    R += "{\"function\":\"" + jsonEscape(D.function) + "\",\"kind\":\"" +
         D.kind + "\",\"before\":\"" + jsonEscape(D.before) +
         "\",\"after\":\"" + jsonEscape(D.after) + "\",\"before_block\":\"" +
         D.beforeBlock + "\",\"after_block\":\"" + D.afterBlock +
         "\",\"reason\":\"" + D.reason + "\",\"before_ir\":\"" +
         jsonEscape(D.beforeIR) + "\",\"after_ir\":\"" + jsonEscape(D.afterIR) +
         "\",\"confidence\":\"" +
         (D.score >= 95 ? "high"
          : D.score > 0 ? "medium"
                        : "unrated") +
         "\",\"score\":" + std::to_string(D.score) +
         ",\"type_compatible\":" + (D.typeCompatible ? "true" : "false") +
         ",\"operand_agreements\":" + std::to_string(D.operandAgreements) +
         ",\"operand_conflicts\":" + std::to_string(D.operandConflicts) +
         ",\"operand_unknown\":" + std::to_string(D.operandUnknown) + "}";
  }
  return R + "]}\n";
}
std::string statsToString(const DiffStats &S) {
  std::ostringstream O;
  O << "functions_compared=" << S.functionsCompared
    << " functions_added=" << S.functionsAdded
    << " functions_deleted=" << S.functionsDeleted
    << " blocks_matched=" << S.blocksMatched
    << " instructions_matched=" << S.instructionsMatched
    << " instructions_added=" << S.instructionsAdded
    << " instructions_deleted=" << S.instructionsDeleted
    << " instructions_modified=" << S.instructionsModified
    << " expressions_inlined=" << S.expressionsInlined;
  return O.str();
}
std::string jsonEscape(const std::string &Input) {
  std::string Out;
  Out.reserve(Input.size() + 16);
  for (unsigned char C : Input) {
    switch (C) {
    case '"':
      Out += "\\\"";
      break;
    case '\\':
      Out += "\\\\";
      break;
    case '\n':
      Out += "\\n";
      break;
    case '\r':
      Out += "\\r";
      break;
    case '\t':
      Out += "\\t";
      break;
    default:
      if (C < 0x20) {
        const char Hex[] = "0123456789abcdef";
        Out += "\\u00";
        Out += Hex[(C >> 4) & 0xF];
        Out += Hex[C & 0xF];
      } else {
        Out += static_cast<char>(C);
      }
    }
  }
  return Out;
}

} // namespace patchirm
