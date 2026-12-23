// The element of a member array: 8 and 50.
// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint %[0-9]+ %[0-9]+[^=%]+%[0-9]+ = OpLoad %_struct_[0-9]+ %[0-9]+[^=%]+OpStore
#include <metal_stdlib>
using namespace metal;
struct Z {
    uint x;
    uint y;
    static uint n(thread Z &a) { a.y += 1u; return a.y; }
    thread uint &operator[](uint i) { x = n(*this); return y; }
};
struct H { uint pad; Z z[2]; };
kernel void k(device uint *o [[buffer(0)]]) {
    H h = { 0u, { { 1u, 5u }, { 2u, 7u } } };
    h.z[1][1] = 50u;
    o[0] = h.z[1].x;
    o[1] = h.z[1].y;
}
