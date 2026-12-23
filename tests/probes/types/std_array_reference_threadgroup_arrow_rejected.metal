// EXPECT: error is not a pointer
// array<T, N> is not a pointer, so e->b on a threadgroup array reference is refused.
#include <metal_stdlib>
using namespace metal;
struct E { uint a; uint b; };
static uint f(threadgroup array<E, 2> &e) { return e->b; }
kernel void std_array_reference_threadgroup_arrow_rejected(device uint *o [[buffer(0)]]) {
	threadgroup array<E, 2> g;
	o[0] = f(g);
}
