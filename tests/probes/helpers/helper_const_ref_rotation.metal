// A member function given its own object: o.x is read after x, the same member, is written: 6.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
struct C { float x; float y;
    void add(const thread C &o) { x = o.y; y = -o.x; } };
kernel void k(device uint *o [[buffer(0)]]) {
    C a = { 1.0f, 2.0f };
    a.add(a);
    o[0] = uint(a.x + 2.0f * a.y + 8.0f);
}
