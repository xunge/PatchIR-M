#ifndef PATCHIRM_SNAPSHOT_ANALYSIS_H
#define PATCHIRM_SNAPSHOT_ANALYSIS_H

#include "llvm/IR/PassManager.h"
#include "llvm/Support/raw_ostream.h"
#include <cstddef>

namespace llvm {
class Module;
}

namespace patchirm {

class SnapshotAnalysis : public llvm::AnalysisInfoMixin<SnapshotAnalysis> {
public:
  struct Result {
    std::size_t functions = 0;
    std::size_t declarations = 0;
    std::size_t blocks = 0;
    std::size_t instructions = 0;
    void print(llvm::raw_ostream &OS) const;
  };

  Result run(llvm::Module &M, llvm::ModuleAnalysisManager &AM);

private:
  friend llvm::AnalysisInfoMixin<SnapshotAnalysis>;
  static llvm::AnalysisKey Key;
};

class SnapshotPrinterPass : public llvm::PassInfoMixin<SnapshotPrinterPass> {
public:
  llvm::PreservedAnalyses run(llvm::Module &M,
                              llvm::ModuleAnalysisManager &AM);
};

} // namespace patchirm

#endif
