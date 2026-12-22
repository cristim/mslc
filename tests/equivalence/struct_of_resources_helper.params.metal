#include <metal_stdlib>
using namespace metal;

static float look(texture2d<float> a, sampler s) { return a.sample(s, float2(0), level(0)).x; }
static void run(device float* p, texture2d<float> a, sampler s, uint i) { p[i] = look(a, s); }

kernel void k(device float* all_p, texture2d<float> all_images_a, sampler all_images_s,
	uint g [[thread_position_in_grid]])
{
	run(all_p, all_images_a, all_images_s, g);
}
