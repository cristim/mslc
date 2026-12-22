// EXPECT: error names a sampler with a bias, which a helper function does not take
// MSL 2.10: a struct member reaches a helper as a parameter does.
#include <metal_stdlib>
using namespace metal;
struct E { const thread sampler *v; };
float4 look(thread E &e, texture2d<float> u) { return u.sample(*e.v, float2(0.5)); }
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); E e; e.v = &s; return look(e, t); }
