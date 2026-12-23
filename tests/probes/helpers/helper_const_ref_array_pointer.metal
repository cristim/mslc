// A pointer that may write the elements makes the const reference a pointer: the array is passed itself. array<T, N>
// converts to no pointer, so the pointer takes a built-in array, and the result is the referenced element: 1.
// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_ptr_Function__arr_[A-Za-z0-9_]+[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function__arr_[A-Za-z0-9_]+
// DISASM-NO-MATCH: OpFunctionParameter %_arr_
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Function__arr_[A-Za-z0-9_]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ $1 %[0-9]+
#include <metal_stdlib>
using namespace metal;
uint ap(const thread array<uint, 3> &a, thread uint *b) { b[0] += 1u; return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 3> a = { { 1u, 2u, 3u } };
    uint b[3] = { 4u, 5u, 6u };
    o[0] = ap(a, b);
}
