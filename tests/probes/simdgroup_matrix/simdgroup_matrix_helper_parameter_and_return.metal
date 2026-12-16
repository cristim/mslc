// EXPECT: valid
// A matrix is passed by value, returned and bound to a thread reference like any struct.
#include <metal_stdlib>
using namespace metal;
static simdgroup_float8x8 diagonal(float v) { return simdgroup_float8x8(v); }
static void put(simdgroup_float8x8 m, device float* o) { simdgroup_store(m, o); }
static void get(thread simdgroup_float8x8& m, const device float* a) { simdgroup_load(m, a); }
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m = diagonal(a[0]);
	put(m, o);
	get(m, a);
	put(m, o + 64);
}
