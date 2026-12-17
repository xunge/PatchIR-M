#pragma once
#include "Serialization.h"
#include "llvm/IR/Instruction.h"
#include <map>
#include <set>
namespace patchirm {
// Optional representation pass, after identities and final Value names are
// fixed.
class InlineRepresentation {
  const Serializer &Render;
  std::set<const llvm::Instruction *> Candidates;
  unsigned MaxDepth;
  std::string rewrite(const std::string &Text, unsigned Depth,
                      std::set<const llvm::Instruction *> &Used) const;

public:
  InlineRepresentation(const Serializer &R,
                       std::set<const llvm::Instruction *> C, unsigned Depth)
      : Render(R), Candidates(std::move(C)), MaxDepth(Depth) {}
  std::string instruction(const llvm::Instruction &I,
                          std::set<const llvm::Instruction *> &Used) const;
};
} // namespace patchirm
