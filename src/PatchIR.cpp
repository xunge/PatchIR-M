#include "patchirm/PatchIR.h"

#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Argument.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/InstrTypes.h"
#include "llvm/IR/CFG.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DebugInfo.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Operator.h"
#include "llvm/Support/raw_ostream.h"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <utility>

namespace patchirm {
namespace {

using llvm::Argument;
using llvm::BasicBlock;
using llvm::BinaryOperator;
using llvm::CastInst;
using llvm::CmpInst;
using llvm::Function;
using llvm::GetElementPtrInst;
using llvm::Instruction;
using llvm::Module;
using llvm::SelectInst;
using llvm::Value;

std::string valueOperand(const Value *V) {
  std::string S;
  llvm::raw_string_ostream OS(S);
  V->printAsOperand(OS, false);
  OS.flush();
  return S;
}

std::string typeString(const llvm::Type *T) {
  std::string S;
  llvm::raw_string_ostream OS(S);
  T->print(OS);
  OS.flush();
  return S;
}

std::string instructionString(const Instruction &I) {
  std::string S;
  llvm::raw_string_ostream OS(S);
  I.print(OS);
  OS.flush();
  return S;
}

std::string functionSignature(const Function &F) {
  std::string S;
  llvm::raw_string_ostream OS(S);
  F.getFunctionType()->print(OS);
  OS.flush();
  return S;
}

bool isIdentifierChar(char C) {
  return std::isalnum(static_cast<unsigned char>(C)) || C == '_' ||
         C == '.' || C == '$' || C == '-';
}

void replaceToken(std::string &Text, const std::string &From,
                  const std::string &To) {
  if (From.empty() || From == To)
    return;
  std::size_t Pos = 0;
  while ((Pos = Text.find(From, Pos)) != std::string::npos) {
    const std::size_t End = Pos + From.size();
    const bool LeftOK = Pos == 0 || !isIdentifierChar(Text[Pos - 1]);
    const bool RightOK = End >= Text.size() || !isIdentifierChar(Text[End]);
    if (LeftOK && RightOK) {
      Text.replace(Pos, From.size(), To);
      Pos += To.size();
    } else {
      Pos = End;
    }
  }
}

std::string stripDebugAttachments(std::string S) {
  // Debug locations do not describe program behavior and are unstable across
  // separately compiled revisions. Other metadata is intentionally retained.
  const std::vector<std::string> Markers = {", !dbg !", ", !DIAssignID !"};
  for (const std::string &Marker : Markers) {
    std::size_t Pos = 0;
    while ((Pos = S.find(Marker, Pos)) != std::string::npos) {
      std::size_t End = Pos + Marker.size();
      while (End < S.size() && std::isdigit(static_cast<unsigned char>(S[End])))
        ++End;
      S.erase(Pos, End - Pos);
    }
  }
  return S;
}

struct BlockIds {
  std::unordered_map<const BasicBlock *, unsigned> IDs;
  unsigned get(const BasicBlock *BB) const {
    auto It = IDs.find(BB);
    return It == IDs.end() ? 0U : It->second;
  }
};

struct InstPairing {
  enum class Kind { Match, Delete, Add };
  Kind K;
  Instruction *Before = nullptr;
  Instruction *After = nullptr;
};

struct BlockPairing {
  BasicBlock *Before = nullptr;
  BasicBlock *After = nullptr;
  unsigned PatchID = 0;
};

std::vector<Instruction *> semanticInstructions(BasicBlock &BB) {
  std::vector<Instruction *> Out;
  for (Instruction &I : BB) {
    if (llvm::isa<llvm::DbgInfoIntrinsic>(&I))
      continue;
    Out.push_back(&I);
  }
  return Out;
}

std::string opcode(const Instruction &I) { return I.getOpcodeName(); }

int instructionSimilarity(const Instruction &A, const Instruction &B) {
  if (A.getOpcode() != B.getOpcode())
    return -100;

  int Score = 10;
  if (typeString(A.getType()) == typeString(B.getType()))
    Score += 3;
  if (A.getNumOperands() == B.getNumOperands())
    Score += 2;
  if (instructionString(A) == instructionString(B))
    Score += 3;

  if (const auto *AI = llvm::dyn_cast<llvm::ICmpInst>(&A)) {
    const auto *BI = llvm::dyn_cast<llvm::ICmpInst>(&B);
    if (BI && AI->getPredicate() == BI->getPredicate())
      Score += 2;
  }
  if (const auto *AI = llvm::dyn_cast<llvm::FCmpInst>(&A)) {
    const auto *BI = llvm::dyn_cast<llvm::FCmpInst>(&B);
    if (BI && AI->getPredicate() == BI->getPredicate())
      Score += 2;
  }
  if (const auto *AC = llvm::dyn_cast<llvm::CallBase>(&A)) {
    const auto *BC = llvm::dyn_cast<llvm::CallBase>(&B);
    if (BC && AC->getCalledFunction() && BC->getCalledFunction() &&
        AC->getCalledFunction()->getName() ==
            BC->getCalledFunction()->getName())
      Score += 3;
  }

  const unsigned Common = std::min(A.getNumOperands(), B.getNumOperands());
  for (unsigned I = 0; I < Common; ++I) {
    if (typeString(A.getOperand(I)->getType()) ==
        typeString(B.getOperand(I)->getType()))
      ++Score;
  }
  return Score;
}

std::vector<InstPairing> alignInstructions(BasicBlock &Before,
                                           BasicBlock &After) {
  auto A = semanticInstructions(Before);
  auto B = semanticInstructions(After);
  const int Gap = 7;
  const std::size_t N = A.size();
  const std::size_t M = B.size();
  std::vector<std::vector<int>> DP(N + 1, std::vector<int>(M + 1, 0));
  std::vector<std::vector<unsigned char>> Prev(
      N + 1, std::vector<unsigned char>(M + 1, 0));

  for (std::size_t I = 1; I <= N; ++I) {
    DP[I][0] = DP[I - 1][0] - Gap;
    Prev[I][0] = 1; // delete
  }
  for (std::size_t J = 1; J <= M; ++J) {
    DP[0][J] = DP[0][J - 1] - Gap;
    Prev[0][J] = 2; // add
  }

  for (std::size_t I = 1; I <= N; ++I) {
    for (std::size_t J = 1; J <= M; ++J) {
      const int Sim = instructionSimilarity(*A[I - 1], *B[J - 1]);
      const int Diag = Sim > 0 ? DP[I - 1][J - 1] + Sim : -100000;
      const int Del = DP[I - 1][J] - Gap;
      const int Add = DP[I][J - 1] - Gap;
      if (Diag >= Del && Diag >= Add) {
        DP[I][J] = Diag;
        Prev[I][J] = 0;
      } else if (Del >= Add) {
        DP[I][J] = Del;
        Prev[I][J] = 1;
      } else {
        DP[I][J] = Add;
        Prev[I][J] = 2;
      }
    }
  }

  std::vector<InstPairing> Reverse;
  std::size_t I = N;
  std::size_t J = M;
  while (I > 0 || J > 0) {
    const unsigned char P = Prev[I][J];
    if (I > 0 && J > 0 && P == 0) {
      Reverse.push_back({InstPairing::Kind::Match, A[I - 1], B[J - 1]});
      --I;
      --J;
    } else if (I > 0 && (J == 0 || P == 1)) {
      Reverse.push_back({InstPairing::Kind::Delete, A[I - 1], nullptr});
      --I;
    } else {
      Reverse.push_back({InstPairing::Kind::Add, nullptr, B[J - 1]});
      --J;
    }
  }
  std::reverse(Reverse.begin(), Reverse.end());
  return Reverse;
}

struct BlockFeatures {
  std::map<unsigned, unsigned> Opcodes;
  std::string Terminator;
  unsigned Size = 0;
  unsigned PhiCount = 0;
  unsigned PredCount = 0;
  unsigned SuccCount = 0;
  std::string Name;
};

BlockFeatures features(BasicBlock &BB) {
  BlockFeatures F;
  F.Name = BB.getName().str();
  for (Instruction &I : BB) {
    if (llvm::isa<llvm::DbgInfoIntrinsic>(&I))
      continue;
    ++F.Size;
    ++F.Opcodes[I.getOpcode()];
    if (llvm::isa<llvm::PHINode>(&I))
      ++F.PhiCount;
  }
  if (Instruction *T = BB.getTerminator())
    F.Terminator = T->getOpcodeName();
  F.PredCount = static_cast<unsigned>(llvm::pred_size(&BB));
  F.SuccCount = static_cast<unsigned>(llvm::succ_size(&BB));
  return F;
}

int blockSimilarity(BasicBlock &A, BasicBlock &B) {
  const BlockFeatures FA = features(A);
  const BlockFeatures FB = features(B);
  int Score = 0;
  if (!FA.Terminator.empty() && FA.Terminator == FB.Terminator)
    Score += 8;
  else if (!FA.Terminator.empty() && !FB.Terminator.empty())
    Score -= 3;

  unsigned Shared = 0;
  for (const auto &KV : FA.Opcodes) {
    auto It = FB.Opcodes.find(KV.first);
    if (It != FB.Opcodes.end())
      Shared += std::min(KV.second, It->second);
  }
  Score += static_cast<int>(std::min(Shared, 8U) * 2U);
  const unsigned SizeDelta = FA.Size > FB.Size ? FA.Size - FB.Size
                                                : FB.Size - FA.Size;
  Score += std::max(0, 5 - static_cast<int>(std::min(SizeDelta, 5U)));
  if (FA.PhiCount == FB.PhiCount)
    Score += 2;
  if (FA.PredCount == FB.PredCount)
    ++Score;
  if (FA.SuccCount == FB.SuccCount)
    ++Score;
  if (!FA.Name.empty() && FA.Name == FB.Name)
    ++Score; // Weak hint only; structural evidence dominates.
  return Score;
}

std::vector<int> matchBlocks(Function &Before, Function &After) {
  std::vector<BasicBlock *> A;
  std::vector<BasicBlock *> B;
  for (BasicBlock &BB : Before)
    A.push_back(&BB);
  for (BasicBlock &BB : After)
    B.push_back(&BB);

  struct Candidate {
    int Score;
    unsigned AI;
    unsigned BI;
  };
  std::vector<Candidate> Candidates;
  for (unsigned I = 0; I < A.size(); ++I) {
    for (unsigned J = 0; J < B.size(); ++J) {
      Candidates.push_back({blockSimilarity(*A[I], *B[J]), I, J});
    }
  }
  std::sort(Candidates.begin(), Candidates.end(),
            [](const Candidate &X, const Candidate &Y) {
              if (X.Score != Y.Score)
                return X.Score > Y.Score;
              if (X.AI != Y.AI)
                return X.AI < Y.AI;
              return X.BI < Y.BI;
            });

  std::vector<int> AfterToBefore(B.size(), -1);
  std::vector<bool> UsedA(A.size(), false);
  std::vector<bool> UsedB(B.size(), false);
  for (const Candidate &C : Candidates) {
    if (C.Score < 7)
      break;
    if (!UsedA[C.AI] && !UsedB[C.BI]) {
      UsedA[C.AI] = true;
      UsedB[C.BI] = true;
      AfterToBefore[C.BI] = static_cast<int>(C.AI);
    }
  }
  return AfterToBefore;
}

bool isInlineSafe(const Instruction &I) {
  if (I.mayHaveSideEffects())
    return false;
  return llvm::isa<GetElementPtrInst>(I) ||
         llvm::isa<BinaryOperator>(I) || llvm::isa<CastInst>(I) ||
         llvm::isa<CmpInst>(I) || llvm::isa<SelectInst>(I);
}

std::string renderExpression(const Value *V, const BlockIds &IDs,
                             const std::unordered_map<const Value *,
                                                      std::string> &ValueNames,
                             const std::unordered_set<const Instruction *> &Candidates,
                             std::unordered_set<const Instruction *> &UsedInline,
                             unsigned Depth, unsigned MaxDepth);

std::string renderValue(const Value *V, const BlockIds &IDs,
                        const std::unordered_map<const Value *, std::string> &ValueNames,
                        const std::unordered_set<const Instruction *> &Candidates,
                        std::unordered_set<const Instruction *> &UsedInline,
                        unsigned Depth, unsigned MaxDepth) {
  if (const auto *BB = llvm::dyn_cast<BasicBlock>(V))
    return "%bb" + std::to_string(IDs.get(BB));

  auto NameIt = ValueNames.find(V);
  if (NameIt != ValueNames.end())
    return NameIt->second;

  if (const auto *I = llvm::dyn_cast<Instruction>(V)) {
    if (Candidates.count(I) && Depth < MaxDepth && I->getNumUses() == 1) {
      std::unordered_set<const Instruction *> NestedUsed;
      std::string Expr = renderExpression(V, IDs, ValueNames, Candidates,
                                          NestedUsed, Depth, MaxDepth);
      if (!Expr.empty()) {
        UsedInline.insert(NestedUsed.begin(), NestedUsed.end());
        UsedInline.insert(I);
        return Expr;
      }
    }
  }
  return valueOperand(V);
}

std::string renderExpression(const Value *V, const BlockIds &IDs,
                             const std::unordered_map<const Value *,
                                                      std::string> &ValueNames,
                             const std::unordered_set<const Instruction *> &Candidates,
                             std::unordered_set<const Instruction *> &UsedInline,
                             unsigned Depth, unsigned MaxDepth) {
  const auto *I = llvm::dyn_cast<Instruction>(V);
  if (!I || !isInlineSafe(*I) || Depth >= MaxDepth)
    return {};

  auto Arg = [&](unsigned N) {
    return renderValue(I->getOperand(N), IDs, ValueNames, Candidates,
                       UsedInline, Depth + 1, MaxDepth);
  };
  std::string Out;

  if (const auto *GEP = llvm::dyn_cast<GetElementPtrInst>(I)) {
    Out = "gep";
    if (GEP->isInBounds())
      Out += " inbounds";
    Out += " " + typeString(GEP->getSourceElementType()) + "(";
    for (unsigned N = 0; N < GEP->getNumOperands(); ++N) {
      if (N)
        Out += ", ";
      Out += Arg(N);
    }
    Out += ")";
  } else if (const auto *BO = llvm::dyn_cast<BinaryOperator>(I)) {
    Out = BO->getOpcodeName();
    if (BO->hasNoSignedWrap())
      Out += " nsw";
    if (BO->hasNoUnsignedWrap())
      Out += " nuw";
    if (BO->isExact())
      Out += " exact";
    Out += " " + typeString(BO->getType()) + "(" + Arg(0) + ", " + Arg(1) + ")";
  } else if (const auto *CI = llvm::dyn_cast<llvm::ICmpInst>(I)) {
    Out = "icmp ";
    Out += llvm::CmpInst::getPredicateName(CI->getPredicate()).str();
    Out += " " + typeString(CI->getOperand(0)->getType()) + "(" + Arg(0) +
           ", " + Arg(1) + ")";
  } else if (const auto *CF = llvm::dyn_cast<llvm::FCmpInst>(I)) {
    Out = "fcmp ";
    Out += llvm::CmpInst::getPredicateName(CF->getPredicate()).str();
    Out += " " + typeString(CF->getOperand(0)->getType()) + "(" + Arg(0) +
           ", " + Arg(1) + ")";
  } else if (const auto *Cast = llvm::dyn_cast<CastInst>(I)) {
    Out = Cast->getOpcodeName();
    Out += " " + typeString(Cast->getSrcTy()) + "(" + Arg(0) + " to " +
           typeString(Cast->getDestTy()) + ")";
  } else if (const auto *Sel = llvm::dyn_cast<SelectInst>(I)) {
    (void)Sel;
    Out = "select " + typeString(I->getOperand(0)->getType()) + "(" + Arg(0) +
          ", " + Arg(1) + ", " + Arg(2) + ")";
  }

  // Keep an inline expression only when it is not obviously longer than the
  // producer instruction. This is a deterministic size heuristic, not a
  // substitute for tokenizer measurements.
  if (Out.empty() || Out.size() > instructionString(*I).size() + 12)
    return {};
  return Out;
}

std::string renderInstruction(
    const Instruction &I, const BlockIds &IDs,
    const std::unordered_map<const Value *, std::string> &ValueNames,
    const std::unordered_set<const Instruction *> &InlineCandidates,
    std::unordered_set<const Instruction *> &UsedInline, unsigned MaxDepth) {
  std::string S = stripDebugAttachments(instructionString(I));

  // Replace all operands from right to left in terms of LLVM's own printed
  // operand spelling. The replacement syntax remains intentionally LLVM-like,
  // but may contain compact inline expressions and is not required to parse.
  std::vector<std::pair<std::string, std::string>> Replacements;
  for (unsigned N = 0; N < I.getNumOperands(); ++N) {
    const Value *Operand = I.getOperand(N);
    const std::string From = valueOperand(Operand);
    const std::string To = renderValue(Operand, IDs, ValueNames,
                                       InlineCandidates, UsedInline, 0,
                                       MaxDepth);
    if (From != To)
      Replacements.emplace_back(From, To);
  }
  std::stable_sort(Replacements.begin(), Replacements.end(),
                   [](const auto &A, const auto &B) {
                     return A.first.size() > B.first.size();
                   });
  for (const auto &Replacement : Replacements)
    replaceToken(S, Replacement.first, Replacement.second);

  auto SelfIt = ValueNames.find(&I);
  if (SelfIt != ValueNames.end())
    replaceToken(S, valueOperand(&I), SelfIt->second);
  return S;
}

std::string renderInstructionPlain(const Instruction &I, const BlockIds &IDs) {
  std::string S = stripDebugAttachments(instructionString(I));
  for (unsigned N = 0; N < I.getNumOperands(); ++N) {
    if (const auto *BB = llvm::dyn_cast<BasicBlock>(I.getOperand(N))) {
      replaceToken(S, valueOperand(BB), "%bb" + std::to_string(IDs.get(BB)));
    }
  }
  return S;
}

std::string functionHeader(const Function &F) {
  return "FUNC @" + F.getName().str();
}

std::string renderFullFunction(Function &F, const BlockIds &IDs, char Prefix) {
  BlockIds EffectiveIDs = IDs;
  if (EffectiveIDs.IDs.empty()) {
    unsigned Next = 0;
    for (BasicBlock &BB : F)
      EffectiveIDs.IDs[&BB] = Next++;
  }
  std::string Out;
  for (BasicBlock &BB : F) {
    Out += "@@ bb" + std::to_string(EffectiveIDs.get(&BB)) + "\n";
    for (Instruction &I : BB) {
      if (llvm::isa<llvm::DbgInfoIntrinsic>(&I))
        continue;
      Out += Prefix;
      Out += " ";
      Out += renderInstructionPlain(I, EffectiveIDs);
      Out += "\n";
    }
  }
  return Out;
}

std::string diffMatchedBlocks(Function &Before, Function &After,
                              const BlockIds &BeforeIDs,
                              const BlockIds &AfterIDs,
                              const std::vector<BlockPairing> &Pairs,
                              std::unordered_map<const Value *, std::string> &ValueNames,
                              DiffStats &Stats, const DiffOptions &Options) {
  std::string Out;
  std::unordered_set<const Instruction *> AllInlineCandidates;
  std::vector<std::pair<BlockPairing, std::vector<InstPairing>>> Work;

  for (const BlockPairing &BP : Pairs) {
    if (!BP.Before || !BP.After)
      continue;
    auto Ops = alignInstructions(*BP.Before, *BP.After);
    for (const InstPairing &Op : Ops) {
      if (Op.K == InstPairing::Kind::Match) {
        ++Stats.instructionsMatched;
        if (!Op.Before->getType()->isVoidTy() &&
            !Op.After->getType()->isVoidTy())
          ValueNames[Op.After] = valueOperand(Op.Before);
      } else if (Op.K == InstPairing::Kind::Add) {
        ++Stats.instructionsAdded;
        if (Options.inlineExpressions && Op.After->getNumUses() == 1 &&
            isInlineSafe(*Op.After))
          AllInlineCandidates.insert(Op.After);
      } else {
        ++Stats.instructionsDeleted;
      }
    }
    Work.emplace_back(BP, std::move(Ops));
  }

  // Function arguments are positional identities; their printed names are not.
  auto BI = Before.arg_begin();
  auto AI = After.arg_begin();
  for (; BI != Before.arg_end() && AI != After.arg_end(); ++BI, ++AI) {
    ValueNames[&*AI] = valueOperand(&*BI);
  }

  for (const auto &Entry : Work) {
    const BlockPairing &BP = Entry.first;
    const auto &Ops = Entry.second;
    std::unordered_set<const Instruction *> UsedInline;
    std::vector<std::string> RenderedAfter(Ops.size());
    std::vector<std::string> RenderedBefore(Ops.size());

    for (std::size_t I = 0; I < Ops.size(); ++I) {
      const InstPairing &Op = Ops[I];
      if (Op.Before)
        RenderedBefore[I] = renderInstructionPlain(*Op.Before, BeforeIDs);
      if (Op.After && (Op.K == InstPairing::Kind::Add ||
                       Op.K == InstPairing::Kind::Match)) {
        RenderedAfter[I] = renderInstruction(*Op.After, AfterIDs, ValueNames,
                                             AllInlineCandidates, UsedInline,
                                             Options.maxInlineDepth);
      }
    }

    std::vector<std::string> Lines;
    std::vector<bool> IncludeContext(Ops.size(), false);
    if (Options.context > 0) {
      for (std::size_t I = 0; I < Ops.size(); ++I) {
        const bool IsEdit = Ops[I].K != InstPairing::Kind::Match ||
                            RenderedBefore[I] != RenderedAfter[I];
        if (!IsEdit)
          continue;
        const std::size_t Begin = I > Options.context ? I - Options.context : 0;
        const std::size_t End = std::min(Ops.size(), I + Options.context + 1);
        for (std::size_t J = Begin; J < End; ++J)
          IncludeContext[J] = true;
      }
    }
    for (std::size_t I = 0; I < Ops.size(); ++I) {
      const InstPairing &Op = Ops[I];
      switch (Op.K) {
      case InstPairing::Kind::Match:
        if (RenderedBefore[I] != RenderedAfter[I]) {
          Lines.push_back("- " + RenderedBefore[I]);
          Lines.push_back("+ " + RenderedAfter[I]);
          ++Stats.instructionsModified;
        } else if (IncludeContext[I]) {
          Lines.push_back("  " + RenderedBefore[I]);
        }
        break;
      case InstPairing::Kind::Delete:
        Lines.push_back("- " + RenderedBefore[I]);
        break;
      case InstPairing::Kind::Add:
        if (!UsedInline.count(Op.After))
          Lines.push_back("+ " + RenderedAfter[I]);
        else
          ++Stats.expressionsInlined;
        break;
      }
    }

    if (!Lines.empty()) {
      Out += "@@ bb" + std::to_string(BP.PatchID) + "\n";
      for (const std::string &Line : Lines)
        Out += Line + "\n";
      Out += "\n";
    }
  }
  return Out;
}

std::string diffFunction(Function &Before, Function &After,
                         DiffStats &Stats, const DiffOptions &Options) {
  ++Stats.functionsCompared;
  std::vector<BasicBlock *> BeforeBlocks;
  std::vector<BasicBlock *> AfterBlocks;
  for (BasicBlock &BB : Before)
    BeforeBlocks.push_back(&BB);
  for (BasicBlock &BB : After)
    AfterBlocks.push_back(&BB);

  const std::vector<int> AfterToBefore = matchBlocks(Before, After);
  std::vector<int> BeforeToAfter(BeforeBlocks.size(), -1);
  for (unsigned J = 0; J < AfterToBefore.size(); ++J) {
    if (AfterToBefore[J] >= 0)
      BeforeToAfter[static_cast<unsigned>(AfterToBefore[J])] =
          static_cast<int>(J);
  }

  BlockIds BeforeIDs;
  BlockIds AfterIDs;
  for (unsigned I = 0; I < BeforeBlocks.size(); ++I)
    BeforeIDs.IDs[BeforeBlocks[I]] = I;

  unsigned NextID = static_cast<unsigned>(BeforeBlocks.size());
  for (unsigned J = 0; J < AfterBlocks.size(); ++J) {
    if (AfterToBefore[J] >= 0)
      AfterIDs.IDs[AfterBlocks[J]] =
          static_cast<unsigned>(AfterToBefore[J]);
    else
      AfterIDs.IDs[AfterBlocks[J]] = NextID++;
  }

  std::vector<BlockPairing> Pairs;
  for (unsigned I = 0; I < BeforeBlocks.size(); ++I) {
    if (BeforeToAfter[I] >= 0) {
      const unsigned J = static_cast<unsigned>(BeforeToAfter[I]);
      Pairs.push_back({BeforeBlocks[I], AfterBlocks[J], I});
      ++Stats.blocksMatched;
    } else {
      Pairs.push_back({BeforeBlocks[I], nullptr, I});
    }
  }
  for (unsigned J = 0; J < AfterBlocks.size(); ++J) {
    if (AfterToBefore[J] < 0)
      Pairs.push_back({nullptr, AfterBlocks[J], AfterIDs.get(AfterBlocks[J])});
  }

  std::unordered_map<const Value *, std::string> ValueNames;
  std::string Body;
  // Matched blocks are processed first. Unmatched blocks are represented as
  // full additions/deletions; they are not silently omitted.
  std::vector<BlockPairing> Matched;
  std::vector<BlockPairing> Unmatched;
  for (const BlockPairing &P : Pairs) {
    if (P.Before && P.After)
      Matched.push_back(P);
    else
      Unmatched.push_back(P);
  }
  Body += diffMatchedBlocks(Before, After, BeforeIDs, AfterIDs, Matched,
                            ValueNames, Stats, Options);

  for (const BlockPairing &P : Unmatched) {
    std::string Lines;
    if (P.Before) {
      for (Instruction *I : semanticInstructions(*P.Before)) {
        Lines += "- " + renderInstructionPlain(*I, BeforeIDs) + "\n";
        ++Stats.instructionsDeleted;
      }
    } else if (P.After) {
      std::unordered_set<const Instruction *> NoInline;
      std::unordered_set<const Instruction *> Used;
      for (Instruction *I : semanticInstructions(*P.After)) {
        Lines += "+ " + renderInstruction(*I, AfterIDs, ValueNames, NoInline,
                                            Used, Options.maxInlineDepth) + "\n";
        ++Stats.instructionsAdded;
      }
    }
    if (!Lines.empty()) {
      Body += "@@ bb" + std::to_string(P.PatchID) + "\n";
      Body += Lines + "\n";
    }
  }

  if (functionSignature(Before) != functionSignature(After)) {
    Body = "- signature " + functionSignature(Before) + "\n+ signature " +
           functionSignature(After) + "\n" + Body;
  }
  if (Body.empty())
    return {};
  return functionHeader(Before) + "\n" + Body;
}

std::string fullFunctionDiff(Function &F, char Prefix, DiffStats &Stats) {
  ++Stats.functionsCompared;
  BlockIds IDs;
  unsigned N = 0;
  for (BasicBlock &BB : F)
    IDs.IDs[&BB] = N++;
  std::string Out = functionHeader(F) + "\n";
  Out += Prefix;
  Out += " define ";
  Out += functionSignature(F);
  Out += "\n";
  Out += renderFullFunction(F, IDs, Prefix);
  if (Prefix == '+') {
    for (BasicBlock &BB : F)
      Stats.instructionsAdded += static_cast<unsigned>(semanticInstructions(BB).size());
    ++Stats.functionsAdded;
  } else {
    for (BasicBlock &BB : F)
      Stats.instructionsDeleted += static_cast<unsigned>(semanticInstructions(BB).size());
    ++Stats.functionsDeleted;
  }
  return Out;
}

std::map<std::string, Function *> functionMap(Module &M) {
  std::map<std::string, Function *> Result;
  for (Function &F : M)
    Result.emplace(F.getName().str(), &F);
  return Result;
}

std::string moduleLevelDiff(Module &Before, Module &After) {
  std::map<std::string, std::string> A;
  std::map<std::string, std::string> B;
  for (llvm::GlobalVariable &G : Before.globals()) {
    std::string S;
    llvm::raw_string_ostream OS(S);
    G.print(OS);
    OS.flush();
    A["global:" + G.getName().str()] = S;
  }
  for (llvm::GlobalVariable &G : After.globals()) {
    std::string S;
    llvm::raw_string_ostream OS(S);
    G.print(OS);
    OS.flush();
    B["global:" + G.getName().str()] = S;
  }
  for (llvm::StructType *ST : Before.getIdentifiedStructTypes()) {
    if (!ST->hasName())
      continue;
    std::string S;
    llvm::raw_string_ostream OS(S);
    ST->print(OS);
    OS.flush();
    A["type:" + ST->getName().str()] = S;
  }
  for (llvm::StructType *ST : After.getIdentifiedStructTypes()) {
    if (!ST->hasName())
      continue;
    std::string S;
    llvm::raw_string_ostream OS(S);
    ST->print(OS);
    OS.flush();
    B["type:" + ST->getName().str()] = S;
  }

  std::set<std::string> Keys;
  for (const auto &KV : A)
    Keys.insert(KV.first);
  for (const auto &KV : B)
    Keys.insert(KV.first);

  std::string Out;
  for (const std::string &K : Keys) {
    auto IA = A.find(K);
    auto IB = B.find(K);
    if (IA != A.end() && IB != B.end() && IA->second == IB->second)
      continue;
    if (Out.empty())
      Out += "MODULE\n";
    if (IA != A.end())
      Out += "- " + IA->second + "\n";
    if (IB != B.end())
      Out += "+ " + IB->second + "\n";
  }
  return Out;
}

} // namespace

std::string generatePatchIR(Module &Before, Module &After,
                            const DiffOptions &Options, DiffStats &Stats) {
  Stats = DiffStats{};
  std::string Output = moduleLevelDiff(Before, After);
  auto A = functionMap(Before);
  auto B = functionMap(After);
  std::set<std::string> Names;
  for (const auto &KV : A)
    Names.insert(KV.first);
  for (const auto &KV : B)
    Names.insert(KV.first);

  std::set<std::string> Selected;
  if (Options.functions.empty()) {
    Selected = Names;
  } else {
    Selected.insert(Options.functions.begin(), Options.functions.end());
  }

  for (const std::string &Name : Selected) {
    auto IA = A.find(Name);
    auto IB = B.find(Name);
    if (IA == A.end() && IB == B.end())
      continue;
    if (IA == A.end()) {
      if (!IB->second->isDeclaration()) {
        Output += fullFunctionDiff(*IB->second, '+', Stats) + "\n";
      } else {
        Output += "FUNC @" + Name + "\n+ declare " +
                  functionSignature(*IB->second) + "\n\n";
        ++Stats.functionsAdded;
      }
      continue;
    }
    if (IB == B.end()) {
      if (!IA->second->isDeclaration()) {
        Output += fullFunctionDiff(*IA->second, '-', Stats) + "\n";
      } else {
        Output += "FUNC @" + Name + "\n- declare " +
                  functionSignature(*IA->second) + "\n\n";
        ++Stats.functionsDeleted;
      }
      continue;
    }

    Function &FA = *IA->second;
    Function &FB = *IB->second;
    if (FA.isDeclaration() && FB.isDeclaration()) {
      if (functionSignature(FA) != functionSignature(FB)) {
        Output += "FUNC @" + Name + "\n";
        Output += "- declare " + functionSignature(FA) + "\n";
        Output += "+ declare " + functionSignature(FB) + "\n\n";
      }
      continue;
    }
    if (FA.isDeclaration() && !FB.isDeclaration()) {
      Output += "FUNC @" + Name + "\n- declare " + functionSignature(FA) +
                "\n+ define " + functionSignature(FB) + "\n";
      Output += renderFullFunction(FB, BlockIds{}, '+') + "\n";
      ++Stats.functionsAdded;
      continue;
    }
    if (!FA.isDeclaration() && FB.isDeclaration()) {
      Output += "FUNC @" + Name + "\n- define " + functionSignature(FA) +
                "\n+ declare " + functionSignature(FB) + "\n";
      Output += renderFullFunction(FA, BlockIds{}, '-') + "\n";
      ++Stats.functionsDeleted;
      continue;
    }
    Output += diffFunction(FA, FB, Stats, Options);
  }
  return Output;
}

std::string statsToString(const DiffStats &S) {
  std::ostringstream OS;
  OS << "functions_compared=" << S.functionsCompared
     << " functions_added=" << S.functionsAdded
     << " functions_deleted=" << S.functionsDeleted
     << " blocks_matched=" << S.blocksMatched
     << " instructions_matched=" << S.instructionsMatched
     << " instructions_added=" << S.instructionsAdded
     << " instructions_deleted=" << S.instructionsDeleted
     << " instructions_modified=" << S.instructionsModified
     << " expressions_inlined=" << S.expressionsInlined;
  return OS.str();
}

std::string jsonEscape(const std::string &Input) {
  std::string Out;
  Out.reserve(Input.size() + 16);
  for (unsigned char C : Input) {
    switch (C) {
    case '"': Out += "\\\""; break;
    case '\\': Out += "\\\\"; break;
    case '\n': Out += "\\n"; break;
    case '\r': Out += "\\r"; break;
    case '\t': Out += "\\t"; break;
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
