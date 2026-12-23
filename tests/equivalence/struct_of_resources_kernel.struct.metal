#include <metal_stdlib>
using namespace metal;
// MSL specification 2.12.2: a struct of resources is its members written as separate parameters, with or without
// attributes, among ordinary parameters.
struct C { float x; };
struct Images { texture2d<float> a [[texture(2)]]; texture2d<float> b; sampler s; };
struct All { const device float* p; constant C* c [[buffer(0)]]; Images images; };

kernel void k(device float* o, All all, texture2d<float> t, uint g [[thread_position_in_grid]])
{
	o[g] = all.p[g] + all.c->x + all.images.a.read(uint2(g)).x + all.images.b.sample(all.images.s, float2(0), level(0)).x
		+ t.read(uint2(g)).x;
}
