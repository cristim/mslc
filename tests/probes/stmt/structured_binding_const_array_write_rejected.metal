// EXPECT: error cannot store through "b", which is in the constant address space or declared const
//
// auto keeps the const of an array's elements in the copy, as C++ gives it the type "const uint[2]".
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_const_array_write_rejected(device uint *o [[buffer(0)]])
{
    const uint x[2] = { o[0], 2u }; auto [a, b] = x; b = 5u; o[1] = a + b;
}
