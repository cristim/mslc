// EXPECT: valid
// An element picked by a varying index and passed to a helper: the helper's loads and its sampled image are
// non-uniform too, which Vulkan needs (spirv-val does not check it). Four decorations at the call site (two
// indices, two access chains) and three in the helper (image, sampler, sampled image).
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform
// DISASM-NO-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; array<sampler, 2> s; };
float4 f(texture2d<float> x, sampler s) { return x.sample(s, float2(0.5)); }
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[0] = f(r.t[i], r.s[i & 1]);
}
