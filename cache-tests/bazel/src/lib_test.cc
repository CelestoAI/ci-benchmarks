// Built once per generated library with LIB_HEADER and LIB_NS set.
#include <cstdio>

#include LIB_HEADER

int main() {
  if (!LIB_NS::SelfCheck() || LIB_NS::Value() == 0) {
    std::fprintf(stderr, "%s failed its self check\n", LIB_NS::Name().c_str());
    return 1;
  }
  return 0;
}
