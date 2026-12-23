// A member call in an argument writes the object, or another operand, of the call around it (cristim/mslc#550): the
// outer call has to see the write wherever C++17 gives it the object rather than an earlier copy. Every value is a uint.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=13 cases=2 elems=192

struct C {
	uint v;
	uint bump(uint x) thread { v += x; return v; }
	void add(uint x) thread { v += x; }
	uint get(uint x) const { return v * 1000u + x; }
	uint self(uint x) thread { return get(bump(x)); }
};
struct H { C inner; };
void addTo(thread C &c, uint x) { c.v += x; }
uint read(thread const C &c, uint x) { return c.v * 1000u + x; }

kernel void member_call_argument_write(
	device const uint *seed [[buffer(0)]], device uint *out [[buffer(1)]],
	uint i [[thread_position_in_grid]])
{
	const uint x = seed[i] & 1023u;
	C c = { x };
	C a[2] = { { x }, { x + 1u } };
	H h = { { x + 2u } };
	a[0].add(a[0].bump(1u));
	a[i & 1u].add(a[i & 1u].bump(2u));
	h.inner.add(h.inner.bump(3u));
	out[i * 12u + 0u] = a[0].v * 4096u + a[1].v;
	out[i * 12u + 1u] = h.inner.v;
	out[i * 12u + 2u] = c.get(c.bump(4u));
	out[i * 12u + 3u] = a[1].get(a[1].bump(5u));
	addTo(a[0], a[0].bump(6u));
	out[i * 12u + 4u] = a[0].v;
	out[i * 12u + 5u] = read(c, c.bump(7u));
	out[i * 12u + 6u] = c.self(8u);
	uint k = i & 1u;
	a[k].add(a[0].bump(k++));
	out[i * 12u + 7u] = a[0].v * 4096u + a[1].v + k;
	uint j = i & 1u;
	out[i * 12u + 8u] = a[j].get(j++) * 8u + j;
	out[i * 12u + 9u] = a[j & 1u].get(a[j & 1u].bump(j++)) * 8u + j;
	out[i * 12u + 10u] = (j > 1u ? a[0] : a[1]).get(j++);
	out[i * 12u + 11u] = c.get(C{ c.bump(9u) }.v);
}
