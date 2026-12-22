// EXPECT: error argument 1 of the call to "w" may be a packed vector
// The instance of w would choose between h overloads by a packing that is not known.
#include <metal_stdlib>
using namespace metal;
static packed_float3 q(int a) { return packed_float3(1.0f); }
static float3 q(float a) { return float3(1.0f); }
static int h(packed_float3 v) { return 2222; }
static int h(float3 v) { return 1111; }
template <typename T> static int w(T v) { return h(v); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = w(q(1)); }
