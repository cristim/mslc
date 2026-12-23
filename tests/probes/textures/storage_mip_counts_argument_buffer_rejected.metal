// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error on a texture parameter of the entry point itself
// FLAG: --storage-mip-counts
// A texture in an argument buffer is not at a Metal texture index, so the host has no index to give its count
// for.
#include <metal_stdlib>
using namespace metal;
struct Arguments {
  array<texture2d<uint, access::write>, 2> t;
  device uint* out;
};
kernel void k(constant Arguments& a [[buffer(0)]]) {
  a.out[0] = a.t[1].get_num_mip_levels();
}
