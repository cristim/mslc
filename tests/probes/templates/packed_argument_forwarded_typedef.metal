// EXPECT: valid
// The packed type named through a typedef carries its packing (calledType since #257).
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
typedef packed_float3 P3;
static P3 q(int a) { return P3(1.0f); }
static float3 q(float a) { return float3(1.0f); }
static int h(P3 v) { return 2222; }
static int h(float3 v) { return 1111; }
template <typename T> static int w(T v) { return h(v); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = w(q(1)); }
