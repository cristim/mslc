// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// An integer texture has no sRGB format, so a function that only writes one has no flags block.
// DISASM-NOT: PushConstant
// REFLECT-NOT: texture_flags
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::write> dst [[texture(0)]], uint2 g [[thread_position_in_grid]]) {
  dst.write(uint4(1), g);
}
