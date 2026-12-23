// EXPECT: valid
// MSL 2.12.1: an array of textures takes one binding with N descriptors; size() is N and a loop index is a
// non-uniform descriptor index.
// REFLECT: { "kind": "TextureArray", "array_length": 4, "metal_index": 0, "descriptor": { "set": 0, "binding": 1 }, "texture_access": "Sample", "param_index": 1, "name": "t" }
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_4
// DISASM: OpCapability ShaderNonUniform
// DISASM: OpCapability SampledImageArrayDynamicIndexing
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], const array<texture2d<float>, 4> t [[texture(0)]],
              uint g [[thread_position_in_grid]]) {
    float s = 0;
    for (uint i = 0; i < t.size(); i++) s += t[i].read(uint2(g, 0)).x;
    o[g] = s;
}
