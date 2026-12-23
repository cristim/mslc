// RUN: grid=16 local=8 cases=3
// A copy constructor runs for an lvalue and not for a temporary, whatever expression names it.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 100u) {} };
Q mk(uint x) { Q q; q.a = x; return q; }
Q operator-(thread const Q &o) { return mk(o.a + 4u); }
thread Q &operator+(thread Q &x, uint y) { x.a += y; return x; }
thread Q &id(thread Q &x) { return x; }
template <typename T> thread T &same(thread T &x) { return x; }
struct H { uint n; Q get() const { return mk(n); } Q operator[](uint i) const { return mk(n + i); } };
struct R { Q q; thread Q &operator[](uint i) { return q; } };
struct M { Q v; M(thread Q &p) : v(-p) {} };
kernel void constructor_value_category(device const uint *in [[buffer(0)]], device uint *o [[buffer(1)]],
	uint g [[thread_position_in_grid]])
{
	uint x = in[g] & 0xffffu;
	device uint *p = o + g * 8;
	Q q;
	q.a = x;
	H h;
	h.n = x + 1u;
	uint z = 0u;
	Q un(-q);
	Q cond(x > 7u ? mk(3u) : mk(x));
	Q comma((z = 2u, mk(x)));
	Q method(h.get());
	Q braced{h.get()};
	Q element(h[2]);
	M member(q);
	p[0] = un.a + cond.a * 3u;
	p[1] = comma.a + z * 7u + method.a * 3u;
	p[2] = braced.a + element.a * 3u + member.v.a * 5u;
	R r;
	r.q.a = x;
	Q call(id(q));
	Q instance(same(q));
	Q binary(q + 2u);
	Q index(r[0]);
	p[3] = call.a + instance.a * 3u;
	p[4] = binary.a + index.a * 3u + q.a * 5u;
}
