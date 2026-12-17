#include "patchirm/PatchIR.h"
#include "patchirm/SnapshotAnalysis.h"
#include "llvm/Config/llvm-config.h"
#include "llvm/IR/Module.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/Compiler.h"
#include "llvm/Support/ErrorHandling.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/SourceMgr.h"
#include <memory>
using namespace llvm;
namespace {
struct PatchIRDiffPass : PassInfoMixin<PatchIRDiffPass> {
  std::string BeforePath, OutputPath, Function;
  explicit PatchIRDiffPass(StringRef Params) {
    SmallVector<StringRef> Parts;
    Params.split(Parts, ';');
    BeforePath = Parts[0].str();
    for (auto P : ArrayRef<StringRef>(Parts).drop_front()) {
      if (P.consume_front("output="))
        OutputPath = P.str();
      else if (P.consume_front("function="))
        Function = P.str();
      else
        report_fatal_error("unknown patchir-diff parameter");
    }
  }
  PreservedAnalyses run(Module &After, ModuleAnalysisManager &) {
    LLVMContext Context;
    SMDiagnostic Error;
    auto Before = parseIRFile(BeforePath, Error, Context);
    if (!Before) {
      Error.print("PatchIRPass", errs());
      report_fatal_error("cannot parse before module");
    }
    patchirm::DiffOptions Options;
    if (!Function.empty())
      Options.functions.push_back(Function);
    patchirm::DiffStats Stats;
    auto Text = patchirm::generatePatchIR(*Before, After, Options, Stats);
    if (OutputPath.empty())
      errs() << Text;
    else {
      std::error_code EC;
      raw_fd_ostream OS(OutputPath, EC, sys::fs::OF_Text);
      if (EC)
        report_fatal_error("cannot write PatchIR output");
      OS << Text;
    }
    return PreservedAnalyses::all();
  }
};
} // namespace
extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "PatchIRPass", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerAnalysisRegistrationCallback(
                [](ModuleAnalysisManager &MAM) {
                  MAM.registerPass([] { return patchirm::SnapshotAnalysis(); });
                });
            PB.registerPipelineParsingCallback(
                [](StringRef Name, ModulePassManager &MPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "patchir-snapshot") {
                    MPM.addPass(patchirm::SnapshotPrinterPass());
                    return true;
                  }
                  if (Name.consume_front("patchir-diff<") &&
                      Name.consume_back(">")) {
                    MPM.addPass(PatchIRDiffPass(Name));
                    return true;
                  }
                  return false;
                });
          }};
}
