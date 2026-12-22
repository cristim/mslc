// EXPECT: error "bias" takes number literals
// MSL 2.10: the option takes a float value, read as the other numeric options are.
#include <metal_stdlib>
using namespace metal;
constant float b = 1.0f;
fragment float4 f(texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(b)); return t.sample(s, float2(0.5)); }
