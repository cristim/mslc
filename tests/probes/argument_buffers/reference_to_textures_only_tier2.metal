// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A struct of textures and samplers only has nothing in memory, so a helper that takes it gets no parameter.
// DISASM: OpFunctionCall
// DISASM: OpFunctionParameter
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> a; sampler s; };
struct R { T first; T second; };
float4 fetch(constant T &t) { return t.a.sample(t.s, float2(0)); }
float4 both(constant R &r) { return fetch(r.first) + fetch(r.second); }
kernel void k(constant R &r [[buffer(0)]], device float4 *o [[buffer(1)]]) { o[0] = both(r); }
