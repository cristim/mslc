// EXPECT: error calculate_clamped_lod through a sampler with a bias is not lowered
// MSL 6.13: what the clamped level includes does not name the bias.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return float4(t.calculate_clamped_lod(s, p.xy)); }
