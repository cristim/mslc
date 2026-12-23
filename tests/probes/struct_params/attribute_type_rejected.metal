// EXPECT: error which its [[buffer]], [[texture]] or [[sampler]] attribute is not valid for
// MSL specification 5.2.1: [[texture(n)]] goes on a texture.
#include <metal_stdlib>
using namespace metal;
struct R { sampler s [[texture(0)]]; };

kernel void k(R r, device float* o [[buffer(0)]])
{
	o[0] = 1;
}
