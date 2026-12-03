// EXPECT: valid
// Top-level textures and samplers keep their bindings; the argument buffer's follow them, so a shader
// without an argument buffer is unchanged.
// REFLECT: "kind": "Texture", "metal_index": 0, "descriptor": { "set": 0, "binding": 1 }
// REFLECT: "kind": "Sampler", "metal_index": 0, "descriptor": { "set": 0, "binding": 2 }
// REFLECT: { "name": "t", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8, "descriptor": { "set": 0, "binding": 3 }
// REFLECT: { "name": "s", "kind": "Sampler", "id": 1, "array_length": 1, "offset": 8, "size": 8, "descriptor": { "set": 0, "binding": 4 }
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; sampler s; };
kernel void k(texture2d<float> top [[texture(0)]], sampler topSampler [[sampler(0)]],
              constant R& r [[buffer(0)]], device float4* out [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    out[i] = top.sample(topSampler, float2(0.5)) + r.t.sample(r.s, float2(0.5));
}
