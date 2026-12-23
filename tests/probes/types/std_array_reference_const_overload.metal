// EXPECT: valid
// DISASM: OpStore
// A read-only device array<T, N> selects the const device overload instead of failing on the mutable one.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
static uint f(device array<uint, 4> &r) { return 1u; }
static uint f(const device array<uint, 4> &r) { return 2u; }
kernel void std_array_reference_const_overload(
	const device S *s [[buffer(0)]],
	device S *m [[buffer(1)]],
	device uint *o [[buffer(2)]]) {
	const device array<uint, 4> &q = m->v;
	o[0] = f(s->v) + f(q) + f(m->v);
}
