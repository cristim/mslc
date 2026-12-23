// EXPECT: error mslc does not lower an array of them there
// MSL specification 2.12.2: array<T, N> members are not lowered in a struct passed by value yet.
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 2> a [[texture(0)]]; };

kernel void k(R r, device float4* o [[buffer(0)]])
{
	o[0] = r.a[0].read(uint2(0));
}
