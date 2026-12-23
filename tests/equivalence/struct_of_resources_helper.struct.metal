#include <metal_stdlib>
using namespace metal;
// MSL specification 2.12.2: a helper that takes a struct of resources is the helper that takes its members.
struct Images { texture2d<float> a; sampler s; };
struct All { device float* p; Images images; };

static float look(Images images) { return images.a.sample(images.s, float2(0), level(0)).x; }
static void run(All all, uint i) { all.p[i] = look(all.images); }

kernel void k(All all, uint g [[thread_position_in_grid]])
{
	run(all, g);
}
