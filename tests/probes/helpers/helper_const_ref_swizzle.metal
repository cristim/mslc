// A member function given its own object: 2 and 1.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { float2 v;
    void add(const thread C &o) { v.xy = o.v.yx; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { float2(1.0f, 2.0f) };
    a.add(a);
    o[0] = uint(a.v.x);
    o[1] = uint(a.v.y);
}
