// EXPECT: valid
// DISASM-MATCH: OpImageSampleExplicitLod
// A by-value texture or sampler parameter may spell out the thread address space, as generated shaders do.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static inline float4 f(thread const texture2d<float> t, const thread sampler s, thread texture2d<float, access::read> r) {
    return t.sample(s, float2(0.5), level(0)) + r.read(uint2(0));
}
template<typename T> static inline float4 g(thread const texture2d<T> t, thread sampler s) { return float4(t.sample(s, float2(0), level(0))); }
kernel void helper_thread_qualified_texture_parameters(device float4 *o [[buffer(0)]], texture2d<float> t [[texture(0)]],
    texture2d<float, access::read> r [[texture(1)]], sampler s [[sampler(0)]]) { o[0] = f(t, s, r) + g(t, s); }
