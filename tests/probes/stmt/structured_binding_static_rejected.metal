// EXPECT: error variables in function scope cannot be declared static
//
// C++17 allows neither on a structured binding.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_static_rejected(device float *o [[buffer(0)]])
{
    static auto [a, b] = P{ 1, 1 }; o[0] = a;
}
