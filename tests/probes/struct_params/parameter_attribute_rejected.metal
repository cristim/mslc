// EXPECT: error takes no attribute of its own
// MSL specification 5.2.1: the members carry the attributes.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
kernel void k(S s [[buffer(0)]]) { s.p[0] = 1; }
