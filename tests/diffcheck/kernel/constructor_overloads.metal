// RUN: grid=16 local=8 cases=3
// Structs and a class template with several constructors (MSL 1.5 / C++17 [over.match.ctor]): each way of naming
// a construction chooses its own constructor, which writes a value only it gives. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct V {
	uint a;
	uint b;
	V() : a(1u), b(2u) {}
	V(uint x) : V(x, x + 3u) {}
	V(uint x, uint y) : a(x), b(y) {}
	V(uint x, uint y, uint z) : a(x + z), b(y) {}
	V(int x) : a(uint(x) * 5u), b(11u) {}
	explicit V(float x) : a(uint(x) + 13u), b(17u) {}
};
struct C {
	uint v;
	C(thread uint &x) : v(x + 100u) {}
	C(const thread uint &x) : v(x + 200u) {}
};
struct D {
	uint s;
	D(uint x, uint y = 40u, uint z = 500u) : s(x + y + z) {}
	D(float f) : s(uint(f) * 2u) {}
	D(bool f, uint y) : s(f ? y : 0u) {}
	D(int f, int g) = delete;
};
struct Z {
	uint k;
	Z() {}
	Z(uint x) : k(x) {}
	Z(uint x, uint y) : k(x * y) {}
};
struct Holder {
	V first;
	V second;
	uint n;
	Holder() : first(3u, 4u), second(), n(9u) {}
	Holder(uint x) : first(x), second(x, x, x), n(x) {}
	Holder(uint x, V v) : first(v), second(int(x)), n(x) {}
};
template <typename T> struct Box {
	T v;
	Box() : v(T(6)) {}
	Box(T x) : Box(x, T(1)) {}
	Box(T x, T y) : v(x * T(10) + y) {}
};
static uint sum(V v) { return v.a * 31u + v.b; }
static V make(uint x) { return V(x, 2u); }
static V makeBraced(uint x) { return V{x}; }
kernel void constructor_overloads(device const uint *in [[buffer(0)]], device uint *o [[buffer(1)]],
	uint g [[thread_position_in_grid]])
{
	uint x = in[g] & 0xffffu;
	uint y = in[g] >> 16;
	int s = int(y);
	float f = float(x);
	device uint *p = o + g * 24;
	V a;
	V b(x);
	V c{x, y};
	V d = {x, y, 5u};
	V e(s);
	V h(f);
	V i = V(b);
	V j(c);
	V k{d};
	a = V(y, x);
	p[0] = sum(a);
	p[1] = sum(b);
	p[2] = sum(c);
	p[3] = sum(d);
	p[4] = sum(e);
	p[5] = sum(h);
	p[6] = sum(i) + sum(j) * 3u + sum(k) * 5u;
	p[7] = sum(make(x)) + sum(makeBraced(y)) * 3u;
	p[8] = sum(V(x, y, 7u)) + sum(V{s}) * 3u + sum(static_cast<V>(y)) * 5u;
	V two[2] = { V(x), V() };
	p[9] = sum(two[0]) + sum(two[1]) * 3u;
	uint m = x;
	const uint n = y;
	p[10] = C(m).v + C(n).v * 3u + C(x + 1u).v * 5u;
	p[11] = D(x).s + D(x, 1u).s * 3u + D(x, 1u, 2u).s * 5u + D(f).s * 7u + D(true, y).s * 11u;
	Z z;
	z.k = y;
	p[12] = z.k + Z(x).k * 3u + Z(x, y).k * 5u + Z{y}.k * 7u;
	Holder h0;
	Holder h1(x);
	Holder h2(y, make(x));
	p[13] = sum(h0.first) + sum(h0.second) * 3u + h0.n * 5u;
	p[14] = sum(h1.first) + sum(h1.second) * 3u + h1.n * 5u;
	p[15] = sum(h2.first) + sum(h2.second) * 3u + h2.n * 5u;
	Box<uint> q0;
	Box<uint> q1(x);
	Box<uint> q2{x, y};
	p[16] = q0.v + q1.v * 3u + q2.v * 5u + Box<uint>(y).v * 7u;
}
