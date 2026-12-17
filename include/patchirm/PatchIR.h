#ifndef PATCHIRM_PATCHIR_H
#define PATCHIRM_PATCHIR_H

#include <string>
#include <vector>

namespace llvm {
class Module;
}

namespace patchirm {

struct DiffOptions {
  std::vector<std::string> functions;
  unsigned context = 0;
  unsigned maxInlineDepth = 2;
  bool inlineExpressions = true;
  bool statistics = false;
};

struct DiffStats {
  unsigned functionsCompared = 0;
  unsigned functionsAdded = 0;
  unsigned functionsDeleted = 0;
  unsigned blocksMatched = 0;
  unsigned instructionsMatched = 0;
  unsigned instructionsAdded = 0;
  unsigned instructionsDeleted = 0;
  unsigned instructionsModified = 0;
  unsigned expressionsInlined = 0;
};

std::string generatePatchIR(llvm::Module &Before, llvm::Module &After,
                            const DiffOptions &Options, DiffStats &Stats);
std::string statsToString(const DiffStats &Stats);
std::string jsonEscape(const std::string &Input);

} // namespace patchirm

#endif
