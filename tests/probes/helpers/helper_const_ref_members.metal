// A member function given its own object: 2 and 10.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    void add(const thread C &o) { n += o.n; m += o.m; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1u, 5u };
    a.add(a);
    o[0] = a.n;
    o[1] = a.m;
}
