#include "patchirm/PatchIR.h"
#include "patchirm/SnapshotAnalysis.h"

#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"

#include <cstdlib>
#include <fstream>
#include <iostream>
#include <memory>
#include <string>
#include <vector>

namespace {

void printUsage(const char *Argv0) {
  llvm::outs()
      << "PatchIR-M v2.0.0\n\n"
      << "Usage:\n  " << Argv0
      << " diff --before before.ll --after after.ll [options]\n\n"
      << "Options:\n"
      << "  --before PATH          Before LLVM IR Module\n"
      << "  --after PATH           After LLVM IR Module\n"
      << "  --output PATH          Write output to PATH (default: stdout)\n"
      << "  --function NAME        Restrict output to a function (repeatable)\n"
      << "  --context N            Context lines (reserved; default 0)\n"
      << "  --format text|json     Output format (default text)\n"
      << "  --diagnostics PATH     Write identity pairing evidence as JSON\n"
      << "  --inline               Opt in to expression compaction\n"
      << "  --no-inline            Disable safe single-use expression "
         "inlining\n"
      << "  --max-inline-depth N   Maximum inline expression depth (default "
         "2)\n"
      << "  --statistics           Print matching/edit statistics to stderr\n"
      << "  --help                 Show this help\n";
}

bool parseUnsigned(const std::string &S, unsigned &Value) {
  try {
    std::size_t Used = 0;
    unsigned long V = std::stoul(S, &Used);
    if (Used != S.size())
      return false;
    Value = static_cast<unsigned>(V);
    return true;
  } catch (...) {
    return false;
  }
}

} // namespace

int main(int argc, char **argv) {
  std::string BeforePath;
  std::string AfterPath;
  std::string OutputPath;
  std::string Format = "text";
  std::string DiagnosticsPath;
  patchirm::DiffOptions Options;
  bool Statistics = false;

  for (int I = 1; I < argc; ++I) {
    const std::string Arg = argv[I];
    auto NeedValue = [&](const char *Name) -> std::string {
      if (I + 1 >= argc) {
        llvm::errs() << "error: missing value for " << Name << "\n";
        std::exit(2);
      }
      return argv[++I];
    };

    if (Arg == "--help" || Arg == "-h") {
      printUsage(argv[0]);
      return 0;
    } else if (Arg == "diff") {
      continue;
    } else if (Arg == "--before") {
      BeforePath = NeedValue("--before");
    } else if (Arg == "--after") {
      AfterPath = NeedValue("--after");
    } else if (Arg == "--output" || Arg == "-o") {
      OutputPath = NeedValue("--output");
    } else if (Arg == "--function") {
      Options.functions.push_back(NeedValue("--function"));
    } else if (Arg == "--context") {
      if (!parseUnsigned(NeedValue("--context"), Options.context)) {
        llvm::errs() << "error: --context expects an unsigned integer\n";
        return 2;
      }
    } else if (Arg == "--max-inline-depth") {
      if (!parseUnsigned(NeedValue("--max-inline-depth"),
                         Options.maxInlineDepth)) {
        llvm::errs() << "error: invalid --max-inline-depth\n";
        return 2;
      }
    } else if (Arg == "--format") {
      Format = NeedValue("--format");
    } else if (Arg == "--diagnostics") {
      DiagnosticsPath = NeedValue("--diagnostics");
      Options.diagnostics = true;
    } else if (Arg == "--inline") {
      Options.inlineExpressions = true;
    } else if (Arg == "--no-inline") {
      Options.inlineExpressions = false;
    } else if (Arg == "--statistics") {
      Statistics = true;
    } else {
      llvm::errs() << "error: unknown argument: " << Arg << "\n";
      printUsage(argv[0]);
      return 2;
    }
  }

  if (BeforePath.empty() || AfterPath.empty()) {
    llvm::errs() << "error: both --before and --after are required\n";
    printUsage(argv[0]);
    return 2;
  }
  if (Format != "text" && Format != "json") {
    llvm::errs() << "error: --format must be text or json\n";
    return 2;
  }

  // Separate contexts prevent named-struct/type uniquing from accidentally
  // coupling two independently compiled Modules.
  llvm::LLVMContext BeforeContext;
  llvm::LLVMContext AfterContext;
  llvm::SMDiagnostic BeforeError;
  llvm::SMDiagnostic AfterError;
  std::unique_ptr<llvm::Module> Before =
      llvm::parseIRFile(BeforePath, BeforeError, BeforeContext);
  if (!Before) {
    BeforeError.print(argv[0], llvm::errs());
    return 1;
  }
  std::unique_ptr<llvm::Module> After =
      llvm::parseIRFile(AfterPath, AfterError, AfterContext);
  if (!After) {
    AfterError.print(argv[0], llvm::errs());
    return 1;
  }

  if (llvm::verifyModule(*Before, &llvm::errs()) ||
      llvm::verifyModule(*After, &llvm::errs()))
    return 1;
  patchirm::DiffStats Stats;
  const std::string Patch =
      patchirm::generatePatchIR(*Before, *After, Options, Stats);
  std::string Result = Patch;
  if (Format == "json")
    Result = "{\"format\":\"patchir-m-v1\",\"patch\":\"" +
             patchirm::jsonEscape(Patch) + "\"}\n";

  if (OutputPath.empty()) {
    llvm::outs() << Result;
  } else {
    std::error_code EC;
    llvm::raw_fd_ostream OS(OutputPath, EC, llvm::sys::fs::OF_Text);
    if (EC) {
      llvm::errs() << "error: cannot open output: " << EC.message() << "\n";
      return 1;
    }
    OS << Result;
  }

  if (!DiagnosticsPath.empty()) {
    std::ofstream DS(DiagnosticsPath);
    if (!DS) {
      llvm::errs() << "error: cannot open diagnostics output\n";
      return 1;
    }
    DS << patchirm::diagnosticsToJSON(Stats);
  }
  if (Statistics)
    llvm::errs() << patchirm::statsToString(Stats) << "\n";
  return 0;
}
