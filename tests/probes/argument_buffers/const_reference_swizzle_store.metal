// EXPECT: error const or in constant memory
// A component of a vector member is not stored through a const reference local.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float4 v; };
struct T { M a; };
kernel void k(device T &s [[buffer(0)]]) { const device M &r = s.a; r.v.x = 1; }
