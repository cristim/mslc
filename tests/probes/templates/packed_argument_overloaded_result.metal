// EXPECT: valid
// Overloads that return a vector and a packed vector carry packing via calledType (#257).
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
static packed_float3 q(int a) { return packed_float3(1.0f); }
static float3 q(float a) { return float3(1.0f); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = f(q(1)); }
