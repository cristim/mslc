// EXPECT: valid
// MSL 5.2.1: the array takes N consecutive indices. b has index 1, so the array of four does not fit at 0 and
// starts at 2, and c takes the free index 0. That an array takes the first run of N free indices is inferred from
// 5.2.1, not checked against Apple's compiler.
// REFLECT: { "kind": "Texture", "metal_index": 1, "descriptor": { "set": 0, "binding": 1 }, "texture_access": "Sample", "param_index": 0, "name": "b" }
// REFLECT: { "kind": "TextureArray", "array_length": 4, "metal_index": 2, "descriptor": { "set": 0, "binding": 2 }, "texture_access": "Sample", "param_index": 1, "name": "t" }
// REFLECT: { "kind": "Texture", "metal_index": 0, "descriptor": { "set": 0, "binding": 3 }, "texture_access": "Sample", "param_index": 2, "name": "c" }
// REFLECT: { "kind": "SamplerArray", "array_length": 1, "metal_index": 4, "descriptor": { "set": 0, "binding": 4 }, "param_index": 3, "name": "one" }
// REFLECT: { "kind": "Sampler", "metal_index": 0, "descriptor": { "set": 0, "binding": 5 }, "param_index": 4, "name": "s" }
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_1
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> b [[texture(1)]], array<texture2d<float>, 4> t, texture2d<float> c,
              array<sampler, 1> one [[sampler(4)]], sampler s, device float* o [[buffer(0)]]) {
    o[0] = b.sample(s, float2(0)).x + t[3].sample(one[0], float2(0)).x + c.sample(s, float2(0)).x;
}
