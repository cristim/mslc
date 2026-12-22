// EXPECT: error is a sampler with a bias, which a helper function does not take
// MSL 2.10: the helper's parameter has no bias to add.
#include <metal_stdlib>
using namespace metal;
float4 look(texture2d<float> u, sampler v) { return u.sample(v, float2(0.5)); }
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return look(t, s); }
