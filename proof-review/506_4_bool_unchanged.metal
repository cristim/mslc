// EXPECT: bool(NaN) stays OpFUnordNotEqual (true); no OpIsNan and no OpConvertFTo in the module
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
o[0] = bool(f[0]) ? 1 : 0; o[1] = f[1] ? 1 : 0; o[2] = any(bool2(float2(f[2], f[3]))) ? 1 : 0;
}
