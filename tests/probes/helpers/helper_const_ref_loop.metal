// Each round reads what the one before wrote: 6.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m; };
uint lp(const thread C &a, thread C &b) {
    uint s = 0u;
    for (uint i = 0u; i < 3u; ++i) { s += a.n; b.n += 1u; }
    return s;
}
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = lp(c, c);
}
