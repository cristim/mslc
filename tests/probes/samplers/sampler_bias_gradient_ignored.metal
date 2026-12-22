// EXPECT: valid
// MSL 2.10: gradients at the call give the level, and a sampler's bias is not added to it (measured on Apple's GPU).
// DISASM-MATCH: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Grad %
// DISASM-NOT: Bias
// DISASM-NOT: OpFAdd
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return t.sample(s, p.xy, gradient2d(p.xy, p.xy)); }
