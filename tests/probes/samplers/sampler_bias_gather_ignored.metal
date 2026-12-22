// EXPECT: valid
// MSL 2.10, 6.13: a gather reads level 0 whatever the sampler's bias (measured: Apple's kernel gathers level 0's four
// texels through a sampler with bias(1.0)).
// DISASM: OpImageGather
// DISASM: OpImageDrefGather
// DISASM-NOT: Bias
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]], depth2d<float> d [[texture(1)]]) { constexpr sampler s(bias(1.0f)); constexpr sampler c(compare_func::less, bias(1.0f)); return t.gather(s, p.xy) + d.gather_compare(c, p.xy, 0.5); }
