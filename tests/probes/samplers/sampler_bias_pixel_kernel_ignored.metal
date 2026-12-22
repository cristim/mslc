// EXPECT: valid
// MSL 2.10: a coord::pixel sampler with a bias samples level 0 in a kernel (measured on Apple's GPU).
// DISASM-MATCH: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Lod %float_0
// DISASM-NOT: Bias
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(coord::pixel, bias(1.0f)); o[0] = t.sample(s, float2(1.5)); }
