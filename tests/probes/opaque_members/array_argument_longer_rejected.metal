// EXPECT: error is an array of another length
#include <metal_stdlib>
using namespace metal;
struct Image { texture2d<float> pixels; sampler smp; };
static float4 first(array<Image, 1> all) { return all[0].pixels.sample(all[0].smp, float2(0)); }
fragment float4 f(texture2d<float> pixels [[texture(0)]], sampler smp [[sampler(0)]]) {
	array<Image, 2> all;
	all[0].pixels = pixels;
	all[0].smp = smp;
	all[1].pixels = pixels;
	all[1].smp = smp;
	return first(all);
}
