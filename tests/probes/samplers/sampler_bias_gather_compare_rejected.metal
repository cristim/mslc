// EXPECT: error gather_compare through a sampler with a bias is not lowered
// MSL 2.10, 6.13: as for gather.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], depth2d<float> d [[texture(0)]]) { constexpr sampler c(compare_func::less, bias(1.0f)); return d.gather_compare(c, p.xy, 0.5); }
