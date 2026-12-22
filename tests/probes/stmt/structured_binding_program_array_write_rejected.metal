// EXPECT: error cannot store through "a", which is in the constant address space or declared const
//
// A copy of a program-scope constant array has const elements.
#include <metal_stdlib>
using namespace metal;
constant uint kA[3] = { 1u, 2u, 3u };
kernel void structured_binding_program_array_write_rejected(device uint *o [[buffer(0)]])
{
    auto [a, b, c] = kA; a = 70u; o[1] = a + b + c;
}
