// EXPECT: valid
// DISASM-MATCH: OpVariable %_ptr_Function__arr_float_uint_2 Function
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__arr_float_uint_2 Function[^%]+(%[0-9]+) = OpVariable %_ptr_Function__arr_float_uint_2 Function
// auto binds the elements of a copy of a C array, which is copied by value ([dcl.struct.bind]): there are two
// arrays, the source and the copy.
#include <metal_stdlib>
using namespace metal;
kernel void structured_binding_array_copy(device float *o [[buffer(0)]])
{
    float v[2] = { 1.0, 2.0 };
    auto [p, q] = v;
    q = 7.0;
    o[0] = v[1] + p + q;
}
