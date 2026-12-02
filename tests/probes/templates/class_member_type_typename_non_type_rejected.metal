// EXPECT: error a dependent type written with "typename" is not lowered
// Refs #416: typename before a name that is no type stays refused.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { enum { kLen = 4 }; };
kernel void k(device float* out [[buffer(0)]]) { typename S<float>::kLen v = 1; out[0] = 1.0f; }
