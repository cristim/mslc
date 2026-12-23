// EXPECT: error which has an anonymous union
//
// The members of an anonymous union share storage; mslc does not take such a struct apart.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
struct U { union { uint u; int i; }; };
kernel void structured_binding_union_rejected(device U *s [[buffer(0)]], device float *o [[buffer(1)]])
{
    device auto& [a] = s[0];
    o[0] = a;
}
