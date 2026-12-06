#pragma once

#include <cstdint>
#include <string>

namespace core {

// FNV-1a hash of text: each generated library checks its own value.
std::uint64_t Fingerprint(const std::string& text);

}  // namespace core
