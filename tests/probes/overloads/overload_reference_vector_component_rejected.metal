// EXPECT: error is an element or member that a mutable reference could bind
// A component of a vector is not an object a reference can bind (Apple: non-const reference cannot bind to
// vector element), and it is still not ranked among overloads.
#include <metal_stdlib>
using namespace metal;
inline void put(thread float& s, device float* p) { s = p[0]; }
inline void put(thread float& s, device half* p) { s = float(p[0]); }
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	float4 v = float4(0);
	put(v.x, a);
	a[i] = v.x;
}
