// An operator[] inlined in another one, both on elements: 8, 50 and 3.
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
struct W {
    Z z[2];
    uint c;
    thread uint &operator[](uint i) { z[i][1] = 50u; return c; }
};
kernel void k(device uint *o [[buffer(0)]]) {
    W w[2] = { { { { 1u, 5u }, { 2u, 7u } }, 0u }, { { { 1u, 5u }, { 2u, 7u } }, 0u } };
    w[1][1] = 3u;
    o[0] = w[1].z[1].x;
    o[1] = w[1].z[1].y;
    o[2] = w[1].c;
}
