// EXPECT: error an argument buffer numbers its members with [[id(n)]]
// mslc limit: [[texture(n)]] on a member belongs to a struct passed by value (MSL specification 5.2.1).
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a [[texture(0)]]; };

kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]])
{
	o[0] = r.a.read(uint2(0));
}
