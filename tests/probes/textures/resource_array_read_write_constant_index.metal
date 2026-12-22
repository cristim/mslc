// EXPECT: valid
// A read_write array indexed by constants: the flag bit of an element is a constant, at its own Metal index
// (31 + 2 is bit 1 of the second word).
// REFLECT: { "kind": "TextureArray", "array_length": 3, "metal_index": 31, "descriptor": { "set": 0, "binding": 0 }, "texture_access": "ReadWrite", "param_index": 0, "name": "t" }
// DISASM-NOT: ArrayDynamicIndexing
// DISASM-NOT: OpVectorExtractDynamic
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<float, access::read_write>, 3> t [[texture(31)]]) {
    t[2].write(t[0].read(uint2(0)), uint2(0));
}
