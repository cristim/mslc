// EXPECT: valid
// The same with the entry points the other way round.
// A helper is emitted once, by whichever entry point reaches it first. The first entry point here has no
// descriptor array and the second passes a varying element, so the helper's loads must be non-uniform for
// both: three decorations in the helper (image, sampler, sampled image) beside four at the second call.
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^N]*OpDecorate %[0-9A-Za-z_]+ NonUniform
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; array<sampler, 2> s; };
float4 f(texture2d<float> x, sampler s) { return x.sample(s, float2(0.5)); }
kernel void second(constant R& r [[buffer(1)]], device float4* o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    o[0] = f(r.t[i], r.s[i & 1]);
}
kernel void first(texture2d<float> x [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
    o[0] = f(x, s);
}
