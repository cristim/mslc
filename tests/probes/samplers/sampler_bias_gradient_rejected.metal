// EXPECT: error with level(...) or gradients through a sampler with a bias
// MSL 2.10: it does not say whether the bias applies to gradients.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return t.sample(s, p.xy, gradient2d(p.xy, p.xy)); }
