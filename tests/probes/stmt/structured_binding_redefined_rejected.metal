// EXPECT: error redefinition of "a" in the same scope
//
// A name of a binding is a local like any other.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_redefined_rejected(device float *o [[buffer(0)]])
{
    float a = o[0]; auto [a, b] = P{ a, 1 }; o[0] = a;
}
