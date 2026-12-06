// EXPECT: valid
// Apple accepts max_anisotropy(0), an inverted lod_clamp, lod_clamp(0, MAXFLOAT) and reduction::weighted_average.
// Anisotropy 0 records as 1 (off); an inverted range collapses to its upper bound (Apple computes min(max(lod, lo), hi)) (a Vulkan sampler needs maxLod >= minLod);
// weighted_average is the default reduction and records nothing.
// REFLECT: "anisotropy": 1, "border_color": "TransparentBlack", "lod_min": 0, "lod_max": 65504
// REFLECT: "lod_min": 1, "lod_max": 1
// REFLECT: "lod_min": 0, "lod_max": 3.40282347e+38
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> t [[texture(0)]]) {
  constexpr sampler a(max_anisotropy(0), reduction::weighted_average);
  constexpr sampler b(lod_clamp(2.0, 1.0));
  constexpr sampler c(lod_clamp(0, MAXFLOAT), reduction::weighted_average, filter::linear);
  return t.sample(a, float2(0.5), level(0)) + t.sample(b, float2(0.5)) + t.sample(c, float2(0.5));
}
