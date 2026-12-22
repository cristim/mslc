// EXPECT: valid
// A vertex function; constant indices need no dynamic indexing capability.
// REFLECT: { "kind": "TextureArray", "array_length": 3, "metal_index": 0, "descriptor": { "set": 0, "binding": 0 }, "texture_access": "Read", "param_index": 0, "name": "t" }
// DISASM-NOT: ArrayDynamicIndexing
// DISASM-NOT: NonUniform
#include <metal_stdlib>
using namespace metal;
vertex float4 v(array<texture2d<float, access::read>, 3> t [[texture(0)]], uint i [[vertex_id]]) {
    return t[0].read(uint2(i, 0)) + t[2].read(uint2(i, 0));
}
