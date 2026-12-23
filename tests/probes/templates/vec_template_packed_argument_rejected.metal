// EXPECT: error no matching function
// A vec<T, N> parameter does not take a packed vector (Apple: no matching function for call).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int g(vec<T, N> v) { return N; }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) { o[0] = g(p[0]); }
