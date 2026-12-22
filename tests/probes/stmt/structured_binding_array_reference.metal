// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__arr_float_uint_2 Function
// DISASM-MATCH-CAPTURED: OpAccessChain %_ptr_Function_float $1 %int_1(_[0-9]+)?[^%a-zA-Z]+OpStore %[0-9]+ %float_7
// thread auto& binds the elements of the array itself: the second name is element 1 ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
kernel void structured_binding_array_reference(device float *o [[buffer(0)]])
{
    float v[2] = { 1.0, 2.0 };
    thread auto& [p, q] = v;
    q = 7.0;
    o[0] = v[0] + v[1] + p;
}
