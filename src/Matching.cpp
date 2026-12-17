#include "Matching.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/IR/CFG.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Dominators.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/Support/raw_ostream.h"
#include <algorithm>
#include <limits>
#include <set>
#include <unordered_map>
namespace patchirm {
using namespace llvm;
std::string typeKey(const Type *T) {
  std::string S;
  raw_string_ostream OS(S);
  T->print(OS);
  return OS.str();
}
std::string operandText(const Value *V) {
  std::string S;
  raw_string_ostream OS(S);
  V->printAsOperand(OS, false);
  return OS.str();
}
namespace {
std::vector<Instruction *> instructions(Function &F) {
  std::vector<Instruction *> R;
  for (auto &B : F)
    for (auto &I : B)
      if (!isa<DbgInfoIntrinsic>(I))
        R.push_back(&I);
  return R;
}
std::string shape(const Instruction &I) {
  std::string S = std::string(I.getOpcodeName()) + ":" + typeKey(I.getType());
  if (auto *C = dyn_cast<CmpInst>(&I))
    S += ":" + std::to_string(C->getPredicate());
  if (auto *G = dyn_cast<GetElementPtrInst>(&I))
    S += ":" + typeKey(G->getSourceElementType());
  if (auto *A = dyn_cast<AllocaInst>(&I))
    S += ":" + typeKey(A->getAllocatedType());
  std::vector<std::string> Parts;
  for (auto &O : I.operands()) {
    std::string P = "|" + typeKey(O->getType());
    if (isa<Constant>(O))
      P += "=" + operandText(O);
    Parts.push_back(P);
  }
  if (isa<PHINode>(I))
    std::sort(Parts.begin(), Parts.end());
  for (auto &P : Parts)
    S += P;
  return S;
}
bool compatible(const Instruction &A, const Instruction &B) {
  if (A.getOpcode() != B.getOpcode() ||
      typeKey(A.getType()) != typeKey(B.getType()))
    return false;
  if (isa<PHINode>(A))
    return true;
  if (A.getNumOperands() != B.getNumOperands())
    return false;
  for (unsigned i = 0; i < A.getNumOperands(); ++i)
    if (typeKey(A.getOperand(i)->getType()) !=
        typeKey(B.getOperand(i)->getType()))
      return false;
  if (auto *CA = dyn_cast<CallBase>(&A)) {
    auto *CB = cast<CallBase>(&B);
    if (CA->getCalledFunction() && CB->getCalledFunction() &&
        CA->getCalledFunction()->getName() !=
            CB->getCalledFunction()->getName())
      return false;
  }
  return true;
}
std::string argUses(const Argument &A) {
  std::vector<std::string> U;
  for (auto *V : A.users())
    if (auto *I = dyn_cast<Instruction>(V))
      for (unsigned i = 0; i < I->getNumOperands(); ++i)
        if (I->getOperand(i) == &A)
          U.push_back(std::string(I->getOpcodeName()) + ":" +
                      std::to_string(i));
  std::sort(U.begin(), U.end());
  std::string S;
  for (auto &X : U)
    S += X + ";";
  return S;
}
std::string argumentProfile(const Argument &A) {
  std::set<const Value *> Seen;
  std::vector<const Value *> Front{&A};
  std::vector<std::string> Features;
  for (unsigned Depth = 0; Depth < 4; ++Depth) {
    std::vector<const Value *> Next;
    for (auto *V : Front)
      if (Seen.insert(V).second)
        for (auto *U : V->users())
          if (auto *I = dyn_cast<Instruction>(U)) {
            Features.push_back(std::to_string(Depth) + ":" + shape(*I));
            Next.push_back(I);
            if (auto *S = dyn_cast<StoreInst>(I))
              if (S->getValueOperand() == V &&
                  isa<AllocaInst>(S->getPointerOperand()))
                Next.push_back(S->getPointerOperand());
          }
    Front = std::move(Next);
  }
  std::sort(Features.begin(), Features.end());
  std::string R;
  for (auto &F : Features)
    R += F + ";";
  return R;
}
// Maximum-weight assignment, padded with zero-valued unmatched choices.
std::vector<int> assignment(const std::vector<std::vector<int>> &W) {
  int N = W.size();
  if (!N)
    return {};
  int M = W[0].size(), K = N + M;
  std::vector<long long> U(K + 1), V(K + 1);
  std::vector<int> P(K + 1), Way(K + 1);
  for (int i = 1; i <= K; ++i) {
    P[0] = i;
    int j0 = 0;
    std::vector<long long> Min(K + 1, 1LL << 50);
    std::vector<bool> Used(K + 1);
    do {
      Used[j0] = true;
      int i0 = P[j0], j1 = 0;
      long long Delta = 1LL << 50;
      for (int j = 1; j <= K; ++j)
        if (!Used[j]) {
          long long Cost =
              -((i0 <= N && j <= M) ? W[i0 - 1][j - 1] : 0) - U[i0] - V[j];
          if (Cost < Min[j]) {
            Min[j] = Cost;
            Way[j] = j0;
          }
          if (Min[j] < Delta) {
            Delta = Min[j];
            j1 = j;
          }
        }
      for (int j = 0; j <= K; ++j)
        if (Used[j]) {
          U[P[j]] += Delta;
          V[j] -= Delta;
        } else
          Min[j] -= Delta;
      j0 = j1;
    } while (P[j0]);
    do {
      int j1 = Way[j0];
      P[j0] = P[j1];
      j0 = j1;
    } while (j0);
  }
  std::vector<int> R(N, -1);
  for (int j = 1; j <= M; ++j)
    if (P[j] && P[j] <= N)
      R[P[j] - 1] = j - 1;
  return R;
}
} // namespace
FunctionMatch matchFunction(Function &A, Function &B) {
  FunctionMatch R;
  std::set<const Value *> Used;
  auto bind = [&](Value *X, Value *Y, std::string Why, int Score) {
    if (R.values.count(Y) || Used.count(X))
      return false;
    R.values[Y] = X;
    R.evidence[Y] = {Why, Score};
    Used.insert(X);
    return true;
  };
  // Names are useful only with compatible types; positional identities require
  // unchanged signature.
  for (auto &Y : B.args())
    if (Y.hasName())
      for (auto &X : A.args())
        if (X.getName() == Y.getName() &&
            typeKey(X.getType()) == typeKey(Y.getType()))
          bind(&X, &Y, "argument-name-type", 100);
  for (auto &Y : B.args())
    if (!R.values.count(&Y)) {
      std::vector<Argument *> C;
      for (auto &X : A.args())
        if (!Used.count(&X) && typeKey(X.getType()) == typeKey(Y.getType()) &&
            argUses(X) == argUses(Y))
          C.push_back(&X);
      unsigned Reverse = 0;
      if (C.size() == 1)
        for (auto &Z : B.args())
          if (!R.values.count(&Z) &&
              typeKey(Z.getType()) == typeKey(Y.getType()) &&
              argUses(Z) == argUses(Y))
            ++Reverse;
      if (C.size() == 1 && Reverse == 1)
        bind(C[0], &Y, "argument-use-type", 95);
    }
  if (typeKey(A.getFunctionType()) == typeKey(B.getFunctionType())) {
    auto X = A.arg_begin();
    for (auto &Y : B.args()) {
      if (!Used.count(&*X) && !R.values.count(&Y))
        bind(&*X, &Y, "argument-position-type", 80);
      ++X;
    }
  }
  // Through stack spills, a parameter's role is described by its consumers
  // rather than its position.
  for (auto &Y : B.args())
    if (!R.values.count(&Y)) {
      auto P = argumentProfile(Y);
      std::vector<Argument *> C;
      for (auto &X : A.args())
        if (!Used.count(&X) && typeKey(X.getType()) == typeKey(Y.getType()) &&
            argumentProfile(X) == P)
          C.push_back(&X);
      unsigned Reverse = 0;
      if (C.size() == 1)
        for (auto &Z : B.args())
          if (!R.values.count(&Z) &&
              typeKey(Z.getType()) == typeKey(Y.getType()) &&
              argumentProfile(Z) == P)
            ++Reverse;
      if (C.size() == 1 && Reverse == 1)
        bind(C[0], &Y, "argument-def-use-neighborhood", 95);
    }
  auto AI = instructions(A), BI = instructions(B);
  // Memory-slot anchors: corresponding parameters spilled into distinct allocas
  // retain storage identities.
  for (auto *Y : BI)
    if (auto *YS = dyn_cast<StoreInst>(Y))
      if (auto *YA = dyn_cast<AllocaInst>(YS->getPointerOperand())) {
        auto T = R.values.find(YS->getValueOperand());
        if (T == R.values.end() || !isa<Argument>(T->second))
          continue;
        std::vector<AllocaInst *> C;
        for (auto *X : AI)
          if (auto *XS = dyn_cast<StoreInst>(X))
            if (XS->getValueOperand() == T->second)
              if (auto *XA = dyn_cast<AllocaInst>(XS->getPointerOperand()))
                if (compatible(*XA, *YA))
                  C.push_back(XA);
        if (C.size() == 1)
          bind(C[0], YA, "parameter-spill-slot", 100);
      }
  std::map<const Value *, unsigned> Id;
  unsigned Next = 0;
  for (auto &X : A.args())
    Id[&X] = Next++;
  for (auto *I : AI)
    Id[I] = Next++;
  auto key = [&](Instruction *I, bool After, bool Exact) -> std::string {
    std::string S = shape(*I);
    std::vector<std::string> Ops;
    auto value = [&](Value *V) {
      if (isa<BasicBlock>(V)) {
        auto *BB = cast<BasicBlock>(V);
        if (After) {
          auto T = R.blocks.find(BB);
          if (T == R.blocks.end())
            return std::string("block?");
          BB = T->second;
        }
        return std::string("block:") + operandText(BB);
      }
      if (isa<Constant>(V))
        return std::string("constant:") + operandText(V);
      if (After) {
        auto T = R.values.find(V);
        if (T == R.values.end())
          return Exact ? std::string("?") : typeKey(V->getType());
        V = T->second;
      }
      return std::string("value:") +
             (Id.count(V) ? std::to_string(Id.at(V)) : operandText(V));
    };
    if (auto *P = dyn_cast<PHINode>(I)) {
      for (unsigned n = 0; n < P->getNumIncomingValues(); ++n)
        Ops.push_back(value(P->getIncomingValue(n)) + "@" +
                      value(P->getIncomingBlock(n)));
      std::sort(Ops.begin(), Ops.end());
    } else
      for (auto &O : I->operands())
        Ops.push_back(value(O));
    for (auto &O : Ops)
      S += "/" + O;
    return S;
  };
  auto exactRound = [&]() {
    bool Changed = false;
    std::map<std::string, std::vector<Instruction *>> X, Y;
    for (auto *I : AI)
      if (!Used.count(I))
        X[key(I, false, true)].push_back(I);
    for (auto *I : BI)
      if (!R.values.count(I))
        Y[key(I, true, true)].push_back(I);
    for (auto &KV : Y) {
      auto It = X.find(KV.first);
      if (It != X.end() && It->second.size() == 1 && KV.second.size() == 1 &&
          compatible(*It->second[0], *KV.second[0]))
        Changed |= bind(It->second[0], KV.second[0], "exact-operands", 100);
    }
    return Changed;
  };
  // CFG anchors: entry is invariant. Unique content anchors distinguish
  // same-opcode call blocks.
  std::vector<BasicBlock *> AB, BB;
  for (auto &X : A)
    AB.push_back(&X);
  for (auto &Y : B)
    BB.push_back(&Y);
  R.blocks[&B.getEntryBlock()] = &A.getEntryBlock();
  std::set<const BasicBlock *> UsedBlocks{&A.getEntryBlock()};
  auto blockShape = [](BasicBlock *X) {
    std::string S;
    for (auto &I : *X)
      if (!isa<DbgInfoIntrinsic>(I))
        S += shape(I) + ";";
    return S;
  };
  std::map<std::string, std::vector<BasicBlock *>> BX, BY;
  for (auto *X : AB)
    if (!UsedBlocks.count(X))
      BX[blockShape(X)].push_back(X);
  for (auto *Y : BB)
    if (!R.blocks.count(Y))
      BY[blockShape(Y)].push_back(Y);
  for (auto &KV : BY) {
    auto T = BX.find(KV.first);
    if (T != BX.end() && T->second.size() == 1 && KV.second.size() == 1) {
      R.blocks[KV.second[0]] = T->second[0];
      UsedBlocks.insert(T->second[0]);
    }
  }
  // Surviving explicit names are anchors only when the block content has
  // evidence.
  for (auto *Y : BB)
    if (!R.blocks.count(Y) && Y->hasName())
      for (auto *X : AB)
        if (!UsedBlocks.count(X) && X->getName() == Y->getName()) {
          bool Shared = false;
          for (auto &I : *X)
            for (auto &J : *Y)
              if (shape(I) == shape(J))
                Shared = true;
          if (Shared) {
            R.blocks[Y] = X;
            UsedBlocks.insert(X);
          }
          break;
        }
  DominatorTree AD(A), BD(B);
  LoopInfo AL(AD), BL(BD);
  for (unsigned Round = 0; Round < 3; ++Round) {
    std::vector<BasicBlock *> X, Y;
    for (auto *V : AB)
      if (!UsedBlocks.count(V))
        X.push_back(V);
    for (auto *V : BB)
      if (!R.blocks.count(V))
        Y.push_back(V);
    std::vector<std::vector<int>> W(Y.size(), std::vector<int>(X.size()));
    for (unsigned j = 0; j < Y.size(); ++j)
      for (unsigned i = 0; i < X.size(); ++i) {
        int S = 0;
        std::multiset<std::string> SX, SY;
        for (auto &I : *X[i])
          SX.insert(shape(I));
        for (auto &I : *Y[j])
          SY.insert(shape(I));
        unsigned Common = 0;
        for (auto &K : SX) {
          auto T = SY.find(K);
          if (T != SY.end()) {
            ++Common;
            SY.erase(T);
          }
        }
        S +=
            int(40 * Common /
                std::max<std::size_t>(1, std::max(X[i]->size(), Y[j]->size())));
        if (X[i]->getTerminator()->getOpcode() ==
            Y[j]->getTerminator()->getOpcode())
          S += 5;
        if (AL.getLoopDepth(X[i]) == BL.getLoopDepth(Y[j]))
          S += 3;
        for (auto *P : predecessors(Y[j])) {
          auto T = R.blocks.find(P);
          if (T != R.blocks.end())
            for (auto *Q : predecessors(X[i]))
              if (Q == T->second)
                S += 12;
        }
        for (auto *P : successors(Y[j])) {
          auto T = R.blocks.find(P);
          if (T != R.blocks.end())
            for (auto *Q : successors(X[i]))
              if (Q == T->second)
                S += 12;
        }
        if (X[i]->hasName() && X[i]->getName() == Y[j]->getName())
          S += 12;
        // Successor position breaks structural symmetry only after stronger
        // content/name evidence.
        for (auto &K : R.blocks) {
          auto *XT = K.second->getTerminator();
          auto *YT = K.first->getTerminator();
          if (XT->getNumSuccessors() == YT->getNumSuccessors())
            for (unsigned n = 0; n < XT->getNumSuccessors(); ++n)
              if (XT->getSuccessor(n) == X[i] && YT->getSuccessor(n) == Y[j])
                S += 3;
        }
        // Dominator consistency with known anchors is evidence, not a mandatory
        // condition after CFG edits.
        for (auto &K : R.blocks)
          if (AD.dominates(K.second, X[i]) == BD.dominates(K.first, Y[j]))
            S += 1;
        W[j][i] = S >= 30 ? S : 0;
      }
    auto Chosen = assignment(W);
    bool Changed = false;
    for (unsigned j = 0; j < Chosen.size(); ++j)
      if (Chosen[j] >= 0) {
        unsigned i = Chosen[j];
        int S = W[j][i];
        bool Ambiguous = false;
        for (unsigned k = 0; k < X.size(); ++k)
          if (k != i && W[j][k] >= S)
            Ambiguous = true;
        for (unsigned k = 0; k < Y.size(); ++k)
          if (k != j && W[k][i] >= S)
            Ambiguous = true;
        if (S > 0 && !Ambiguous) {
          R.blocks[Y[j]] = X[i];
          UsedBlocks.insert(X[i]);
          Changed = true;
        }
      }
    if (!Changed)
      break;
  }
  // Def-use neighborhood refinement resolves cyclic PHIs and repeated opcode
  // roles without SSA spelling. Colors are internal partition keys; no
  // probabilistic confidence is claimed.
  std::map<const Value *, std::string> Colors;
  auto seed = [&](Value *V, bool After) {
    if (isa<BasicBlock>(V)) {
      auto *P = cast<BasicBlock>(V);
      if (After) {
        auto T = R.blocks.find(P);
        if (T == R.blocks.end())
          return std::string("unmapped-block");
        P = T->second;
      }
      return std::string("block:") +
             std::to_string(std::distance(A.begin(), P->getIterator()));
    }
    if (isa<Constant>(V))
      return std::string("constant:") + operandText(V);
    auto T = R.values.find(V);
    if (After && T != R.values.end())
      return std::string("anchor:") + std::to_string(Id[T->second]);
    if (!After && Used.count(V))
      return std::string("anchor:") + std::to_string(Id[V]);
    if (auto *I = dyn_cast<Instruction>(V))
      return shape(*I);
    return std::string("argument:") + typeKey(V->getType());
  };
  for (auto *I : AI)
    Colors[I] = seed(I, false);
  for (auto *I : BI)
    Colors[I] = seed(I, true);
  for (unsigned Round = 0; Round < 4; ++Round) {
    auto Old = Colors;
    std::map<std::string, std::string> Intern;
    auto Refine = [&](Instruction *I, bool After) {
      std::string K = seed(I, After);
      if ((After && R.values.count(I)) || (!After && Used.count(I)))
        return K;
      auto C = [&](Value *V) {
        auto T = Old.find(V);
        return T == Old.end() ? seed(V, After) : T->second;
      };
      std::vector<std::string> Ops, Users;
      if (auto *P = dyn_cast<PHINode>(I)) {
        for (unsigned n = 0; n < P->getNumIncomingValues(); ++n)
          Ops.push_back(C(P->getIncomingValue(n)) + "@" +
                        seed(P->getIncomingBlock(n), After));
        std::sort(Ops.begin(), Ops.end());
      } else
        for (auto &O : I->operands())
          Ops.push_back(C(O));
      for (auto *U : I->users())
        if (auto *J = dyn_cast<Instruction>(U))
          for (unsigned n = 0; n < J->getNumOperands(); ++n)
            if (J->getOperand(n) == I)
              Users.push_back(std::to_string(n) + ":" + C(J));
      std::sort(Users.begin(), Users.end());
      for (auto &X : Ops)
        K += "/o" + X;
      for (auto &X : Users)
        K += "/u" + X;
      auto T = Intern.find(K);
      if (T == Intern.end())
        T = Intern.emplace(K, "color:" + std::to_string(Intern.size())).first;
      return T->second;
    };
    for (auto *I : AI)
      Colors[I] = Refine(I, false);
    for (auto *I : BI)
      Colors[I] = Refine(I, true);
  }
  std::map<std::string, std::vector<Instruction *>> CX, CY;
  for (auto *I : AI)
    if (!Used.count(I))
      CX[Colors[I]].push_back(I);
  for (auto *I : BI)
    if (!R.values.count(I))
      CY[Colors[I]].push_back(I);
  for (auto &KV : CY) {
    auto T = CX.find(KV.first);
    if (T != CX.end() && T->second.size() == 1 && KV.second.size() == 1 &&
        compatible(*T->second[0], *KV.second[0]))
      bind(T->second[0], KV.second[0], "unique-def-use-neighborhood", 95);
  }
  // Worklist propagation: unique exact keys resolve dependency chains without
  // quadratic DP.
  for (unsigned Round = 0; Round < 8; ++Round)
    if (!exactRound())
      break;
  // Linear aligned chains: only bind after checking ALL operand identities,
  // never numeric spelling.
  bool Progress = true;
  for (unsigned Round = 0; Round < 8 && Progress; ++Round) {
    Progress = false;
    for (auto &BP : R.blocks) {
      std::vector<Instruction *> X, Y;
      for (auto &I : *BP.second)
        if (!isa<DbgInfoIntrinsic>(I))
          X.push_back(&I);
      for (auto &I : *const_cast<BasicBlock *>(BP.first))
        if (!isa<DbgInfoIntrinsic>(I))
          Y.push_back(&I);
      if (X.size() != Y.size())
        continue;
      for (unsigned n = 0; n < X.size(); ++n) {
        if (Used.count(X[n]) || R.values.count(Y[n]) ||
            !compatible(*X[n], *Y[n]))
          continue;
        if (key(X[n], false, true) == key(Y[n], true, true)) {
          Progress |= bind(X[n], Y[n], "aligned-exact-operands", 100);
          continue;
        }
        // Final linear alignment for a changed pure computation: every SSA
        // input must already have the same identity. Permit at most one literal
        // change.
        if (isa<PHINode>(X[n]) || X[n]->isTerminator() ||
            X[n]->mayReadOrWriteMemory() || X[n]->mayHaveSideEffects())
          continue;
        unsigned Known = 0, ChangedConstants = 0;
        bool Valid = true;
        for (unsigned k = 0; k < X[n]->getNumOperands(); ++k) {
          auto *XV = X[n]->getOperand(k), *YV = Y[n]->getOperand(k);
          if (isa<Constant>(XV) && isa<Constant>(YV)) {
            if (operandText(XV) != operandText(YV))
              ++ChangedConstants;
            continue;
          }
          auto T = R.values.find(YV);
          if (T == R.values.end() || T->second != XV) {
            Valid = false;
            break;
          }
          ++Known;
        }
        if (Valid && Known && ChangedConstants <= 1)
          Progress |= bind(X[n], Y[n], "aligned-verified-inputs", 85);
      }
    }
  }
  // Conservative modification candidates. Unique mutual best, known definitions
  // must agree.
  for (unsigned Round = 0; Round < 6; ++Round) {
    bool Changed = false;
    std::map<std::string, std::vector<Instruction *>> Buckets;
    for (auto *X : AI)
      if (!Used.count(X))
        Buckets[std::string(X->getOpcodeName()) + typeKey(X->getType())]
            .push_back(X);
    struct Candidate {
      Instruction *X;
      Instruction *Y;
      int Score;
    };
    std::vector<Candidate> C;
    for (auto *Y : BI)
      if (!R.values.count(Y)) {
        auto &Bucket =
            Buckets[std::string(Y->getOpcodeName()) + typeKey(Y->getType())];
        // Avoid quadratic fallbacks on large ambiguous regions.
        if (Bucket.size() > 256)
          continue;
        for (auto *X : Bucket) {
          if (!compatible(*X, *Y))
            continue;
          auto BP = R.blocks.find(Y->getParent());
          bool Local = BP != R.blocks.end() && BP->second == X->getParent();
          int Score = Local ? 20 : 0;
          unsigned Known = 0, Conflict = 0, Unknown = 0;
          if (isa<PHINode>(X)) {
            if (!Local)
              continue;
            Score += 10;
          } else
            for (unsigned n = 0; n < X->getNumOperands(); ++n) {
              Value *XV = X->getOperand(n), *YV = Y->getOperand(n);
              if (isa<BasicBlock>(XV)) {
                auto T = R.blocks.find(cast<BasicBlock>(YV));
                if (T != R.blocks.end() && T->second == XV) {
                  Score += 4;
                  ++Known;
                }
                continue;
              }
              if (isa<Constant>(XV) && isa<Constant>(YV)) {
                if (operandText(XV) == operandText(YV)) {
                  Score += 5;
                  ++Known;
                } else
                  Score -= 1;
                continue;
              }
              auto T = R.values.find(YV);
              if (T != R.values.end()) {
                if (T->second == XV) {
                  Score += 8;
                  ++Known;
                } else
                  ++Conflict;
              } else
                ++Unknown;
            }
          // A unique instruction role inside a matched block may legitimately
          // change operands.
          unsigned YCount = 0;
          for (auto &J : *Y->getParent())
            if (!R.values.count(&J) && compatible(*X, J))
              ++YCount;
          unsigned XCount = 0;
          for (auto &J : *X->getParent())
            if (!Used.count(&J) && compatible(J, *Y))
              ++XCount;
          bool UniqueRole = Local && XCount == 1 && YCount == 1;
          if ((Conflict && !UniqueRole) || (!Local && Unknown) ||
              (!Local && !Known))
            continue;
          if (UniqueRole)
            Score += 15;
          if (auto *P = dyn_cast<PHINode>(X)) {
            auto *Q = cast<PHINode>(Y);
            if (typeKey(P->getType()) != typeKey(Q->getType()))
              continue;
          }
          if (Score >= 25)
            C.push_back({X, Y, Score});
        }
      }
    std::map<Instruction *, int> XB, YB;
    std::map<Instruction *, unsigned> XC, YC;
    for (auto &K : C) {
      if (K.Score > XB[K.X]) {
        XB[K.X] = K.Score;
        XC[K.X] = 1;
      } else if (K.Score == XB[K.X])
        ++XC[K.X];
      if (K.Score > YB[K.Y]) {
        YB[K.Y] = K.Score;
        YC[K.Y] = 1;
      } else if (K.Score == YB[K.Y])
        ++YC[K.Y];
    }
    for (auto &K : C)
      if (K.Score == XB[K.X] && K.Score == YB[K.Y] && XC[K.X] == 1 &&
          YC[K.Y] == 1)
        Changed |= bind(K.X, K.Y, "typed-def-use-mutual-best", K.Score);
    if (!Changed)
      break;
    exactRound();
  }
  // Record split/merge membership evidence from instructions whose identities
  // span blocks.
  for (auto &KV : R.values)
    if (auto *Y = dyn_cast<Instruction>(KV.first))
      if (auto *X = dyn_cast<Instruction>(KV.second)) {
        auto T = R.blocks.find(Y->getParent());
        if (T == R.blocks.end() || T->second != X->getParent())
          R.regions.emplace_back(X->getParent(), Y->getParent());
      }
  return R;
}
} // namespace patchirm
