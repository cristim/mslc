// operator+= given its own object: 2 and 10.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %_struct_[0-9]+ %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { uint n; uint m;
    thread C &operator+=(const thread C &o) { n += o.n; m += o.m; return *this; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1u, 5u };
    a += a;
    o[0] = a.n;
    o[1] = a.m;
}
