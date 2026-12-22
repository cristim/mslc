// A const member function called from one that is not: 2.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    uint peek(thread C &b) const { b.n += 1u; return n; }
    uint go(thread C &b) { return peek(b); } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = c.go(c);
}
