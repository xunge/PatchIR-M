#include "patchirm/SnapshotAnalysis.h"

#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/raw_ostream.h"

namespace patchirm {

llvm::AnalysisKey SnapshotAnalysis::Key;

SnapshotAnalysis::Result
SnapshotAnalysis::run(llvm::Module &M, llvm::ModuleAnalysisManager &) {
  Result R;
  for (llvm::Function &F : M) {
    if (F.isDeclaration()) {
      ++R.declarations;
      continue;
    }
    ++R.functions;
    for (llvm::BasicBlock &BB : F) {
      ++R.blocks;
      for (llvm::Instruction &I : BB) {
        (void)I;
        ++R.instructions;
      }
    }
  }
  return R;
}

void SnapshotAnalysis::Result::print(llvm::raw_ostream &OS) const {
  OS << "PatchIR-M snapshot: functions=" << functions
     << " declarations=" << declarations << " blocks=" << blocks
     << " instructions=" << instructions << '\n';
}

llvm::PreservedAnalyses SnapshotPrinterPass::run(
    llvm::Module &M, llvm::ModuleAnalysisManager &AM) {
  auto &R = AM.getResult<SnapshotAnalysis>(M);
  R.print(llvm::errs());
  return llvm::PreservedAnalyses::all();
}

} // namespace patchirm
