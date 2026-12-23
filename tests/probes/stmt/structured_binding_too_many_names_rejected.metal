// EXPECT: error has 3 names, but what it takes apart has 2 members
//
// The number of names has to be the number of members ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_too_many_names_rejected(device float *o [[buffer(0)]])
{
    auto [a, b, c] = P{ o[0], 1 }; o[0] = a;
}
