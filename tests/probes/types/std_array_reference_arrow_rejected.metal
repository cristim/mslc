// EXPECT: error is not a pointer
// array<T, N> is not a pointer, so e->n on a device array reference is refused.
#include <metal_stdlib>
using namespace metal;
struct E { float x; uint n; };
struct S { array<E, 2> e; };
kernel void std_array_reference_arrow_rejected(device S *s [[buffer(0)]], device uint *o [[buffer(1)]]) {
	device array<E, 2> &e = s->e;
	o[0] = e->n;
}
