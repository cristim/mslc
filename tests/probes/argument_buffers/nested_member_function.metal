// EXPECT: error member functions of a struct in an argument buffer
// A member function is refused by that name.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; float get() constant { return k; } };
struct S { M a; M b; };
kernel void k(constant S &s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = s.b.get(); }
