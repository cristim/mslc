// EXPECT: error needs an expression to take apart, not a braced list
//
// A braced list has no type to decompose.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_braced_list_rejected(device float *o [[buffer(0)]])
{
    auto [a, b] = { 1, 2 }; o[0] = a;
}
