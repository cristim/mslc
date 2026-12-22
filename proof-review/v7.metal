// EXPECT error
// No overload takes a bfloat3: neither float3, half3 nor ushort3 may be chosen silently.
#include <metal_stdlib>
using namespace metal;
int f(float3 x) { return 1; }
int f(half3 x) { return 2; }
int f(ushort3 x) { return 4; }
kernel void k(device int* o [[buffer(0)]], device bfloat3* a [[buffer(1)]]) { o[0] = f(a[0]); }
