#!/usr/bin/env bash
# Writes library number $1: a source file ($2) and its header ($3).
# The source pulls in <regex>, <map> and <sstream> so each file takes about a
# second to compile.
set -euo pipefail
n=$1 src=$2 hdr=$3
ns=$(printf 'gen_%03d' "$n")
cat > "$hdr" <<H
#pragma once
#include <cstdint>
#include <string>
namespace $ns {
std::string Name();
std::uint64_t Value();
bool SelfCheck();
}  // namespace $ns
H
cat > "$src" <<C
#include "$(basename "$hdr")"

#include <map>
#include <regex>
#include <sstream>
#include <vector>

#include "src/core.h"

namespace $ns {
namespace {
template <int N>
struct Sum {
  static constexpr std::uint64_t value = N + Sum<N - 1>::value;
};
template <>
struct Sum<0> {
  static constexpr std::uint64_t value = 0;
};
}  // namespace

std::string Name() { return "$ns"; }

std::uint64_t Value() { return Sum<$((n + 100))>::value ^ core::Fingerprint(Name()); }

bool SelfCheck() {
  std::map<std::string, std::vector<int>> groups;
  std::regex word("[a-z]+_([0-9]+)");
  std::smatch match;
  const std::string name = Name();
  if (!std::regex_match(name, match, word)) return false;
  std::istringstream digits(match[1].str());
  int parsed = -1;
  digits >> parsed;
  groups[name].push_back(parsed);
  return parsed == $n && groups.size() == 1;
}
}  // namespace $ns
C
