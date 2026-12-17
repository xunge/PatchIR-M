#include "Serialization.h"
#include "Matching.h"
#include "llvm/IR/DebugInfo.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/Instructions.h"
#include "llvm/Support/raw_ostream.h"
#include <algorithm>
#include <cctype>
#include <functional>
#include <sstream>
namespace patchirm {
using namespace llvm;
namespace {
// Scan LLVM tokens once. Quoted strings are copied verbatim; generated text is
// never rescanned.
std::string
rewrite(const std::string &S,
        const std::function<std::string(char, const std::string &)> &Fn) {
  std::string R;
  bool Quoted = false;
  for (size_t i = 0; i < S.size();) {
    char C = S[i];
    if (C == '"') {
      Quoted = !Quoted;
      R += C;
      ++i;
      continue;
    }
    if (Quoted && C == '\\' && i + 1 < S.size()) {
      R += S.substr(i, 2);
      i += 2;
      continue;
    }
    if (!Quoted && (C == '!' || C == '#') && i + 1 < S.size() &&
        std::isdigit(static_cast<unsigned char>(S[i + 1]))) {
      size_t j = i + 1;
      while (j < S.size() && std::isdigit(static_cast<unsigned char>(S[j])))
        ++j;
      R += Fn(C, S.substr(i + 1, j - i - 1));
      i = j;
    } else {
      R += C;
      ++i;
    }
  }
  return R;
}
} // namespace
Serializer::Serializer(Module &M) : Slots(&M, true) {
  std::string S;
  raw_string_ostream OS(S);
  M.print(OS, nullptr);
  OS.flush();
  std::istringstream In(S);
  std::string L;
  while (std::getline(In, L)) {
    if (L.size() > 1 && L[0] == '!' &&
        std::isdigit(static_cast<unsigned char>(L[1]))) {
      size_t P = L.find(" = ");
      if (P != std::string::npos)
        Metadata[L.substr(1, P - 1)] = L.substr(P + 3);
    }
    if (L.rfind("attributes #", 0) == 0) {
      size_t P = L.find(" = ");
      if (P != std::string::npos)
        Attributes[L.substr(12, P - 12)] = L.substr(P + 3);
    }
  }
}
std::string Serializer::expand(const std::string &S,
                               std::vector<std::string> &Stack) const {
  return rewrite(S, [&](char C, const std::string &N) {
    if (C == '#') {
      auto T = Attributes.find(N);
      return T == Attributes.end() ? "#" + N : "attrs" + T->second;
    }
    auto T = Metadata.find(N);
    if (T == Metadata.end())
      return "!" + N;
    auto P = std::find(Stack.begin(), Stack.end(), N);
    if (P != Stack.end())
      return std::string("!cycle") +
             std::to_string(std::distance(P, Stack.end()));
    Stack.push_back(N);
    auto R = expand(T->second, Stack);
    Stack.pop_back();
    return R;
  });
}
std::string Serializer::normalize(const std::string &S) const {
  std::vector<std::string> Stack;
  return expand(S, Stack);
}
std::string Serializer::instruction(const Instruction &I) const {
  Slots.incorporateFunction(*I.getFunction());
  std::string S;
  raw_string_ostream OS(S);
  I.print(OS, Slots);
  OS.flush();
  return normalize(S);
}
std::string Serializer::global(const GlobalVariable &G) const {
  std::string S;
  raw_string_ostream OS(S);
  G.print(OS, Slots);
  OS.flush();
  return normalize(S);
}
void normalizeModule(Module &M) {
  StripDebugInfo(M);
  for (auto &F : M)
    for (auto &B : F)
      for (auto &I : B)
        I.setMetadata("DIAssignID", nullptr);
  for (auto &G : M.globals())
    G.setMetadata("dbg", nullptr);
}
void nameBefore(Function &F) {
  // Reserve the bb namespace, including names already used by SSA definitions.
  unsigned N = 0;
  for (auto &A : F.args())
    if (!A.hasName() || A.getName().starts_with("bb"))
      A.setName("v_arg" + std::to_string(N++));
  N = 0;
  for (auto &B : F) {
    B.setName("patch.block.tmp." + std::to_string(N++));
    for (auto &I : B)
      if (!I.getType()->isVoidTy() &&
          (!I.hasName() || I.getName().starts_with("bb")))
        I.setName("v" + std::to_string(N++));
  }
  N = 0;
  for (auto &B : F)
    B.setName("bb" + std::to_string(N++));
}
void sortPhi(Function &F) {
  for (auto &B : F)
    for (auto &I : B)
      if (auto *P = dyn_cast<PHINode>(&I)) {
        std::vector<std::pair<BasicBlock *, Value *>> V;
        for (unsigned n = 0; n < P->getNumIncomingValues(); ++n)
          V.emplace_back(P->getIncomingBlock(n), P->getIncomingValue(n));
        std::stable_sort(V.begin(), V.end(), [](auto &X, auto &Y) {
          return X.first->getName() < Y.first->getName();
        });
        for (unsigned n = 0; n < V.size(); ++n) {
          P->setIncomingBlock(n, V[n].first);
          P->setIncomingValue(n, V[n].second);
        }
      }
}
std::set<const GlobalVariable *>
referencedGlobals(Module &M, const std::vector<std::string> &Functions) {
  std::set<const GlobalVariable *> R;
  std::set<const Value *> Seen;
  std::function<void(const Value *)> Visit = [&](const Value *V) {
    if (!Seen.insert(V).second)
      return;
    if (auto *G = dyn_cast<GlobalVariable>(V)) {
      R.insert(G);
      if (G->hasInitializer())
        Visit(G->getInitializer());
      return;
    }
    if (isa<Function>(V))
      return;
    if (auto *U = dyn_cast<User>(V))
      for (auto &O : U->operands())
        Visit(O);
  };
  if (Functions.empty()) {
    for (auto &G : M.globals())
      R.insert(&G);
  } else
    for (auto &N : Functions)
      if (auto *F = M.getFunction(N))
        for (auto &B : *F)
          for (auto &I : B)
            for (auto &O : I.operands())
              Visit(O);
  return R;
}
void matchGlobalNames(Module &A, Module &B) {
  auto Key = [](GlobalVariable &G) {
    return typeKey(G.getValueType()) + ":" + operandText(G.getInitializer());
  };
  std::map<std::string, std::vector<GlobalVariable *>> X, Y;
  for (auto &G : A.globals())
    if (G.hasLocalLinkage() && G.isConstant() && G.hasInitializer())
      X[Key(G)].push_back(&G);
  for (auto &G : B.globals())
    if (G.hasLocalLinkage() && G.isConstant() && G.hasInitializer())
      Y[Key(G)].push_back(&G);
  std::map<GlobalVariable *, std::string> Names;
  std::set<std::string> Taken;
  for (auto &KV : Y) {
    auto T = X.find(KV.first);
    if (T != X.end() && T->second.size() == 1 && KV.second.size() == 1) {
      Names[KV.second[0]] = T->second[0]->getName().str();
      Taken.insert(T->second[0]->getName().str());
    }
  }
  // Move colliding unpaired globals away before applying a permutation.
  unsigned N = 0;
  for (auto &G : B.globals())
    if (!Names.count(&G) && Taken.count(G.getName().str()))
      G.setName("patch.global.new." + std::to_string(N++));
  for (auto &KV : Names)
    KV.first->setName("patch.global.tmp." + std::to_string(N++));
  for (auto &KV : Names)
    KV.first->setName(KV.second);
}
} // namespace patchirm
