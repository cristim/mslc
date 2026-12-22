// EXPECT: error cannot store through "a", which is in the constant address space or declared const
//
// The names of a const binding cannot be written.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_const_write_rejected(device float *o [[buffer(0)]])
{
    const auto [a, b] = P{ o[0], 1 }; a = 2; o[0] = a;
}
