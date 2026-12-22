// A member of a class template: 5 and 5.
// EXPECT: valid
// DISASM-NO-MATCH: OpFunctionParameter %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ $1 $1
#include <metal_stdlib>
using namespace metal;
template <class T> struct V { T x; T y;
    void rot(const thread V<T> &q) { x = q.y; y = q.x; } };
kernel void k(device uint *o [[buffer(0)]]) {
    V<uint> v = { 1u, 5u };
    v.rot(v);
    o[0] = v.x;
    o[1] = v.y;
}
