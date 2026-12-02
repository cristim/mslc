// EXPECT: valid
// Refs #416: a forward declaration that is never used or defined costs nothing.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct P;
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
