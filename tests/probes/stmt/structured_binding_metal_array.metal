// EXPECT: valid
//
// A metal::array is taken apart into its one member, the C array, by value and by reference (measured on Apple).
// DISASM: OpAccessChain %_ptr_Function_uint
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_metal_array(device uint *o [[buffer(0)]])
{
    array<uint, 2> r = { o[0], 4u }; auto [e] = r; thread auto& [f] = r; e[1] += 5u; f[0] = 9u;
    o[1] = e[1] + r[0] + uint(sizeof(e));
}
