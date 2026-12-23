// EXPECT: error is not a buffer, a texture or a sampler
// MSL specification 2.12.2: the struct holds resources only.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a [[texture(0)]]; int c; };

kernel void k(R r, device float* o [[buffer(0)]])
{
	o[0] = r.c;
}
