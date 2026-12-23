// EXPECT: valid
// A pointer and data inside a nested struct of an argument buffer are read from the buffer's memory, and data
// behind a device reference is written there.
// REFLECT: { "name": "in.p", "kind": "Pointer", "id": 1, "array_length": 1, "offset": 8, "size": 8,
// REFLECT: { "name": "in.n", "kind": "Data", "id": 2, "array_length": 1, "offset": 16, "size": 4, "type": "int" }
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;
struct Inner { device float *p; int n; };
struct R { texture2d<float> t; Inner in; };
kernel void k(device R &r [[buffer(0)]]) {
    r.in.n = 3;
    r.in.p[0] = r.t.read(uint2(0)).x;
}
