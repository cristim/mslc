// EXPECT: valid
// An array of textures or samplers takes consecutive indices from a function constant one too, and two arrays
// whose offsets do not overlap are apart.
// REFLECT: "kind": "TextureArray", "array_length": 4, "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "kind": "TextureArray", "array_length": 4, "metal_index_constant": { "spec_id": 65536, "offset": 4 }
// REFLECT: "kind": "SamplerArray", "array_length": 2, "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT-NOT: "metal_index": 0, "descriptor": { "set": 1
// DISASM-MATCH: OpImageSampleExplicitLod
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
constant int d = c + 4;
float4 get(array<texture2d<float>, 4> t, sampler s, uint i) { return t[i].sample(s, float2(0)); }
kernel void k(array<texture2d<float>, 4> a [[texture(c)]], array<texture2d<float>, 4> b [[texture(d)]],
              array<sampler, 2> s [[sampler(c)]], device float4 *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  o[0] = a[1].sample(s[0], float2(0)) + b[g % 4].sample(s[g % 2], float2(0)) + get(a, s[1], g % 4);
}
