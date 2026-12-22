// EXPECT: valid or a loud error listed in known-issues.md: reference member, threadgroup member, optional member
#include <metal_stdlib>
using namespace metal;
constant bool fc [[function_constant(0)]];
struct S { texture2d<float> t [[texture(0), function_constant(fc)]]; };
kernel void k(S s, device float* o [[buffer(0)]]) { if (fc) o[0] = s.t.read(uint2(0)).x; }
