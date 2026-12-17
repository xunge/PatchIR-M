#pragma once
#include "llvm/IR/Function.h"
#include <map>
#include <string>
#include <vector>
namespace patchirm {
struct PairEvidence {
  std::string reason;
  int score = 0;
};
struct FunctionMatch {
  std::map<const llvm::Value *, llvm::Value *> values; // After -> Before
  std::map<const llvm::Value *, PairEvidence> evidence;
  std::map<const llvm::BasicBlock *, llvm::BasicBlock *> blocks;
  std::vector<std::pair<const llvm::BasicBlock *, const llvm::BasicBlock *>>
      regions;
};
FunctionMatch matchFunction(llvm::Function &Before, llvm::Function &After);
std::string typeKey(const llvm::Type *T);
std::string operandText(const llvm::Value *V);
} // namespace patchirm
