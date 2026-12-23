// RUN: grid=16 local=8 cases=3
// Default initialisation runs the default constructor wherever C++ does, and a member initialiser initialises.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct A {
	uint x;
	A() : x(5u) {}
	A(uint a) : x(a) {}
	void operator=(A other) { x = other.x + 50u; }
};
struct B { A a; };
struct C { A a; uint n; C(uint q) : n(q) {} };
struct D { A first; A second; D(uint q) : second(q) {} D(uint q, A v) : first(v), second(first.x + q) {} };
struct W { uint x; W() : x(3u) {} template <typename U> W(U a) : x(uint(a)) {} };
struct J { W w; J(W q) : w(q) {} };
template <typename T> uint fresh(T value) { T made; return made.x * 100u + value.x; }
template <typename T> T same(T value) { return value; }
struct P { A a; P(A v) : a(same(v)) {} };
kernel void constructor_default_init(device const uint *in [[buffer(0)]], device uint *o [[buffer(1)]],
	uint g [[thread_position_in_grid]])
{
	uint x = in[g] & 0xffffu;
	device uint *p = o + g * 8;
	B b;
	B two[2];
	A some[3] = { A(x) };
	C c(x);
	D d(x);
	D e(x, A(x + 1u));
	p[0] = b.a.x + two[1].a.x * 7u + some[0].x + some[2].x * 11u;
	p[1] = c.a.x * 13u + c.n + d.first.x * 17u + d.second.x + e.first.x * 3u + e.second.x;
	uint sum = 0u;
	for (A a; a.x < 8u; a.x += 1u) {
		sum += a.x + x;
	}
	p[2] = sum;
	p[3] = fresh(A(x));
	W w(x);
	J j(w);
	p[4] = j.w.x + P(A(x)).a.x;
}
