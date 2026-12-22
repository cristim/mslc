// The loop writes another member: 3.
// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %[A-Za-z0-9_]+ (%[0-9]+)[^=%]+%[0-9]+ = OpFunctionCall %uint
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $2[^ 0-9]
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint lp(const thread C &a, thread C &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { s += a.n; b.m += 1u; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = lp(c, c);
}
