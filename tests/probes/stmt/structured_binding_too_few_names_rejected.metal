// EXPECT: error has 1 names, but what it takes apart has 2 elements
//
// The number of names has to be the number of elements ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_too_few_names_rejected(device float *o [[buffer(0)]])
{
    float v[2] = { 1, 2 }; auto [a] = v; o[0] = a;
}
