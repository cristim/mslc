// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// DISASM: NonUniform
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; };
struct R { M m[3]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) { o[0] = r.m[i].t.read(uint2(0)); }
