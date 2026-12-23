// EXPECT: valid
// An argument buffer member used in an array length and a static_assert is rewritten like any other use.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float4* p; };

kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]])
{
	float t[sizeof(r.p[0]) / 2];
	static_assert(sizeof(r.p[0]) == 16, "size");
	t[7] = 1;
	o[0] = t[7];
}
