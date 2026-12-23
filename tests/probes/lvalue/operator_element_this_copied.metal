// *this of an element is inside the array, so a reference takes a copy that is stored back: 8 and 50 (cristim/mslc#581).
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
kernel void k(device uint *o [[buffer(0)]]) {
    Z a[2] = { { 1u, 5u }, { 2u, 7u } };
    a[1][1] = 50u;
    o[0] = a[1].x;
    o[1] = a[1].y;
}
