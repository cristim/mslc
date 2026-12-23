// EXPECT: valid
// DISASM-CAPTURE: OpStore (%[0-9]+) %uint_70
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Function__struct_[0-9]+ %[0-9]+
// DISASM-MATCH-CAPTURED: $1 = OpAccessChain %_ptr_Function_uint $2 
// thread auto& on what an operator[] returns by reference binds the referred object, not a copy of it: the write goes
// through the element's own address ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct A { P x[2]; thread P& operator[](int i){ return x[1-i]; } };
kernel void structured_binding_operator_alias(device uint *o [[buffer(0)]])
{
    A a = { { { o[0], o[1] }, { o[2], o[3] } } };
    thread auto& [p, q] = a[0];
    p = 70u;
    o[4] = a.x[1].a + q;
}
