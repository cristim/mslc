// EXPECT: error cannot be declared constexpr
//
// C++17 allows neither on a structured binding.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_constexpr_rejected(device float *o [[buffer(0)]])
{
    constexpr auto [a, b] = P{ 1, 1 }; o[0] = a;
}
