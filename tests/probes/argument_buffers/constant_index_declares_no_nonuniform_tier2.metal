// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A literal index can use the compatibility descriptor array without non-uniform indexing.
// DISASM-NOT: NonUniform
// DISASM-NOT: ArrayDynamicIndexing
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_4
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t [[id(0)]]; array<sampler, 2> s [[id(4)]]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) {
    o[0] = r.t[3].sample(r.s[1], float2(0.5));
}
