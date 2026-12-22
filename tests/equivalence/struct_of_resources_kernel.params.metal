#include <metal_stdlib>
using namespace metal;
struct C { float x; };

kernel void k(device float* o, const device float* all_p, constant C* all_c [[buffer(0)]],
	texture2d<float> all_images_a [[texture(2)]], texture2d<float> all_images_b, sampler all_images_s,
	texture2d<float> t, uint g [[thread_position_in_grid]])
{
	o[g] = all_p[g] + all_c->x + all_images_a.read(uint2(g)).x + all_images_b.sample(all_images_s, float2(0), level(0)).x
		+ t.read(uint2(g)).x;
}
