#pragma once
#include "llvm/IR/Module.h"
#include "llvm/IR/ModuleSlotTracker.h"
#include "llvm/Transforms/Utils/Cloning.h"
#include <map>
#include <set>
#include <string>
namespace patchirm {
class Serializer {
  mutable llvm::ModuleSlotTracker Slots;
  std::map<std::string, std::string> Metadata, Attributes;
  std::string expand(const std::string &S,
                     std::vector<std::string> &Stack) const;

public:
  explicit Serializer(llvm::Module &M);
  std::string normalize(const std::string &S) const;
  std::string instruction(const llvm::Instruction &I) const;
  std::string global(const llvm::GlobalVariable &G) const;
};
void normalizeModule(llvm::Module &M);
void nameBefore(llvm::Function &F);
void sortPhi(llvm::Function &F);
std::set<const llvm::GlobalVariable *>
referencedGlobals(llvm::Module &M, const std::vector<std::string> &Functions);
void matchGlobalNames(llvm::Module &Before, llvm::Module &After);
} // namespace patchirm
