// EXPECT: valid
// MSL 2.12.1: an array of texture buffers is an array of texel buffer descriptors.
// REFLECT: { "kind": "TextureBufferArray", "array_length": 4, "metal_index": 0, "descriptor": { "set": 0, "binding": 1 }, "descriptor_type": "UniformTexelBuffer", "texture_access": "Read", "param_index": 1, "name": "t" }
// DISASM: OpCapability UniformTexelBufferArrayDynamicIndexing
// DISASM: OpCapability UniformTexelBufferArrayNonUniformIndexing
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture_buffer<float>, 4> t [[texture(0)]],
              uint g [[thread_position_in_grid]]) {
    o[g] = t[g & 3].read(g).x;
}
