// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
constant int which [[function_constant(0)]];
struct M { texture2d<float> t; };
struct R { M m[3]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.m[which].t.read(uint2(0)); }
