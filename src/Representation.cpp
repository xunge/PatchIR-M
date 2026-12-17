#include "Representation.h"
#include "Matching.h"
#include "llvm/IR/Instructions.h"
#include <cctype>
namespace patchirm {
using namespace llvm;
std::string
InlineRepresentation::rewrite(const std::string &T, unsigned Depth,
                              std::set<const Instruction *> &Used) const {
  if (Depth >= MaxDepth)
    return T;
  std::map<std::string, const Instruction *> Names;
  for (auto *I : Candidates)
    Names[operandText(I)] = I;
  std::string R;
  bool Quoted = false;
  for (size_t n = 0; n < T.size();) {
    char C = T[n];
    if (C == '"') {
      Quoted = !Quoted;
      R += C;
      ++n;
      continue;
    }
    if (Quoted && C == '\\' && n + 1 < T.size()) {
      R += T.substr(n, 2);
      n += 2;
      continue;
    }
    if (!Quoted && C == '%') {
      size_t End = n + 1;
      if (End < T.size() && T[End] == '"') {
        ++End;
        while (End < T.size()) {
          if (T[End] == '\\' && End + 1 < T.size()) {
            End += 2;
            continue;
          }
          if (T[End++] == '"')
            break;
        }
      } else
        while (End < T.size() &&
               (std::isalnum(static_cast<unsigned char>(T[End])) ||
                T[End] == '_' || T[End] == '.' || T[End] == '$' ||
                T[End] == '-'))
          ++End;
      auto Name = T.substr(n, End - n);
      auto It = Names.find(Name);
      if (It != Names.end()) {
        auto *I = It->second;
        std::string Expr = Render.instruction(*I);
        auto Equal = Expr.find(" = ");
        if (Equal != std::string::npos) {
          Expr = Expr.substr(Equal + 3);
          std::set<const Instruction *> Nested;
          Expr = "(" + rewrite(Expr, Depth + 1, Nested) + ")";
          if (Expr.size() <= Render.instruction(*I).size() + 12) {
            R += Expr;
            Used.insert(I);
            Used.insert(Nested.begin(), Nested.end());
            n = End;
            continue;
          }
        }
      }
      R += Name;
      n = End;
    } else {
      R += C;
      ++n;
    }
  }
  return R;
}
std::string
InlineRepresentation::instruction(const Instruction &I,
                                  std::set<const Instruction *> &Used) const {
  auto T = Render.instruction(I);
  auto Equal = T.find(" = ");
  if (Equal != std::string::npos)
    return T.substr(0, Equal + 3) + rewrite(T.substr(Equal + 3), 0, Used);
  return rewrite(T, 0, Used);
}
} // namespace patchirm
