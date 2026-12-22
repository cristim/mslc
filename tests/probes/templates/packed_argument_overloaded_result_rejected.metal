// EXPECT: error argument 1 of the call to "f" may be a packed vector
// Overloads that return a vector and a packed vector: which one q(1) is cannot be told before the call is lowered.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
static packed_float3 q(int a) { return packed_float3(1.0f); }
static float3 q(float a) { return float3(1.0f); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = f(q(1)); }
