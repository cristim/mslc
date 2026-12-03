// EXPECT: valid
// A local naming an element picked by a varying index keeps the element non-uniform: four at the picks (two
// indices, two chains) and three where the sample loads them.
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform
// DISASM-NO-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; array<sampler, 2> s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    texture2d<float> x = r.t[i];
    sampler s = r.s[i & 1];
    o[0] = x.sample(s, float2(0.5));
}
