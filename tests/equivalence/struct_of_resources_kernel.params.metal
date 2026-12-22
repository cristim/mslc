#include <metal_stdlib>
using namespace metal;
struct C { float x; };

kernel void k(device float* o, const device float* p, constant C* c [[buffer(0)]],
	texture2d<float> a [[texture(2)]], texture2d<float> b, sampler s,
	texture2d<float> t, uint g [[thread_position_in_grid]])
{
	o[g] = p[g] + c->x + a.read(uint2(g)).x + b.sample(s, float2(0), level(0)).x
		+ t.read(uint2(g)).x;
}
