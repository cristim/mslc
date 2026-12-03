// EXPECT: valid
// A dynamic index into an array of written textures needs the storage image capabilities, and the sampled ones
// for the sampled array indexed beside it.
// REFLECT: { "name": "w", "kind": "Texture", "id": 6, "array_length": 3, "offset": 48, "size": 24, "descriptor": { "set": 0, "binding": 3 }, "descriptor_type": "StorageImage", "texture_access": "Write" }
// REFLECT: { "name": "never", "kind": "Texture", "id": 9, "array_length": 2, "offset": 72, "size": 16
// DISASM: OpCapability StorageImageArrayNonUniformIndexing
// DISASM: OpCapability StorageImageArrayDynamicIndexing
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
#include <metal_stdlib>
using namespace metal;
struct R {
    array<texture2d<float>, 4> t [[id(0)]];
    array<sampler, 2> s [[id(4)]];
    array<texture2d<float, access::write>, 3> w [[id(6)]];
    array<texture2d<float>, 2> never [[id(9)]];
};
kernel void k(constant R& r [[buffer(0)]], device uint* idx [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    float4 a = r.t[idx[i]].sample(r.s[0], float2(0.5));
    r.w[idx[i]].write(a, uint2(i, 0));
}
