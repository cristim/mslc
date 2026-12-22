// RUN: grid=16 local=8 cases=3
// A return runs the copy constructor unless it names a temporary or a local that is elided.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct Q {
	uint a;
	Q() {}
	Q(thread const Q &o) : a(o.a + 100u) {}
	Q self() const { return *this; }
};
struct H { Q q; Q get() const { return q; } };
Q same(thread const Q &x) { return x; }
Q operator+(thread const Q &x, uint k) { return x; }
Q second(uint v) { Q all[2]; all[1].a = v; return all[1]; }
Q pick(bool c, uint v) { Q x; x.a = v; Q y; y.a = v + 1u; if (c) return x; return y; }
Q local(uint v) { Q r; r.a = v; return (r); }
Q either(uint v) { Q x; x.a = v; Q y; y.a = v + 1u; return v > 7u ? x : y; }
Q forwarded(uint v) { return local(v); }
Q assigned(thread const Q &x) { Q r = x; return r; }
kernel void constructor_return_copy(device const uint *in [[buffer(0)]], device uint *o [[buffer(1)]],
	uint g [[thread_position_in_grid]])
{
	uint x = in[g] & 0xffffu;
	device uint *p = o + g * 8;
	H h;
	h.q.a = x;
	Q q;
	q.a = x + 1u;
	Q a(same(q));
	Q b{same(q)};
	p[0] = a.a + b.a * 3u;
	p[1] = h.get().a + Q(h.get()).a * 3u;
	p[2] = (q + 1u).a + q.self().a * 3u;
	p[3] = second(x).a + pick(x > 7u, x).a * 3u;
	p[4] = local(x).a + either(x).a * 3u + forwarded(x).a * 5u;
	p[5] = assigned(q).a;
}
