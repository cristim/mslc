// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error on a texture parameter of the entry point itself
// FLAG: --storage-mip-counts
// A helper function's texture parameter does not know which Metal index it was passed, so there is no count
// for it, and it is not answered with 1.
#include <metal_stdlib>
using namespace metal;
uint levels(texture2d<uint, access::write> t) {
  return t.get_num_mip_levels();
}
kernel void k(texture2d<uint, access::write> a [[texture(0)]], device uint* out [[buffer(0)]]) {
  out[0] = levels(a);
}
