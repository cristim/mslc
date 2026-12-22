// EXPECT: error a sample through a sampler with a bias is lowered in a fragment function only
// MSL 2.10: as in a kernel, also with a bias at the call.
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return { t.sample(s, float2(0.5), bias(0.5f)) }; }
