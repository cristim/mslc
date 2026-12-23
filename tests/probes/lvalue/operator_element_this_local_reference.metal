// A local reference to *this is that address too: 8 and 50.
// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint %[0-9]+ %[0-9]+[^=%]+%[0-9]+ = OpLoad %_struct_[0-9]+ %[0-9]+[^=%]+OpStore
#include <metal_stdlib>
using namespace metal;
struct Z {
    uint x;
    uint y;
    static uint n(thread Z &a) { a.y += 1u; return a.y; }
    thread uint &operator[](uint i) { thread Z &r = *this; x = n(r); return y; }
};
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
