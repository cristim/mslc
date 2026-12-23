// EXPECT: valid
// A local device reference to a nested member writes the buffer's memory.
// DISASM: OpStore
// DISASM: OpImageFetch
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> t; float k; };
struct Bar { Foo a; Foo b; };
kernel void k(device Bar &x [[buffer(0)]]) {
    device Foo &f = x.b;
    f.k = f.t.read(uint2(0)).x;
}
