// EXPECT: error cannot appear in its initialiser
//
// A name of a binding is declared before the initialiser and cannot be used in it.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_own_initializer_rejected(device float *o [[buffer(0)]])
{
    auto [a, b] = P{ o[0], b }; o[0] = a;
}
