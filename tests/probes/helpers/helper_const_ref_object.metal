// The object of a const member function is passed like a const reference: 2.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    uint rd(thread C &b) const { b.n += 1u; return n; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C c = { 1u, 5u };
    o[0] = c.rd(c);
}
