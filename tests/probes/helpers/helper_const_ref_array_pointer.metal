// A pointer writes an element of the array the reference names: 2.
// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_ptr_Function__arr_[A-Za-z0-9_]+[^=%]+%[0-9]+ = OpFunctionParameter %_ptr_Function__arr_[A-Za-z0-9_]+
// DISASM-NO-MATCH: OpFunctionParameter %_arr_
#include <metal_stdlib>
using namespace metal;
uint ap(const thread array<uint, 3> &a, thread uint *b) { b[0] += 1u; return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) {
    array<uint, 3> a = { { 1u, 2u, 3u } };
    o[0] = ap(a, a);
}
