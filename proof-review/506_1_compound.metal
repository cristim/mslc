// EXPECT: every OpConvertFToS operand is an OpSelect guarded by OpIsNan (6 conversions: += *= init ternary index shift)
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
 o[0] += f[0]; o[1] *= h[1]; int a[2] = { int(f[2]), 3 }; o[2] = a[0]; o[3] = f[3] > 0 ? 1 : f[4]; o[int(f[5])] = 1; o[4] = o[5] << int(h[6]);
}
