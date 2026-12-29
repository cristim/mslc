// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// DISASM: NonUniform
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; };
struct R { M m[3]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { for (int i = 0; i < 3; i++) { o[i] = r.m[i].t.read(uint2(0)); } }
