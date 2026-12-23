// EXPECT: error is an array
// array<T, N> must be indexed before accessing a member of its element.
#include <metal_stdlib>
using namespace metal;
struct E { float x; uint n; };
struct S { array<E, 2> e; };
kernel void std_array_reference_dot_member_rejected(device S *s [[buffer(0)]], device uint *o [[buffer(1)]]) {
	device array<E, 2> &e = s->e;
	o[0] = e.n;
}
