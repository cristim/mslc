// RUN: grid=16 local=8 cases=3
// "member{...}" in a constructor initialises the member as a declaration with braces does
// (C++17 [class.base.init]/7, [dcl.init.list]). Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct P { uint x; uint y; };
struct N { P p; uint z; };
struct V { uint v; V() : v{7u} {} V(uint a) : v{a + 1u} {} V(uint a, uint b) : v{a * 10u + b} {} };
struct S {
	uint s; uint zero; float2 f; P p; N n; V one; V two; V none; uint c[3]; array<uint, 2> d; float2x2 m;
	uint last;
	S(uint x) : s{x}, zero{}, f{1.0f, 2.0f}, p{x, 2u}, n{{x, 3u}, 4u}, one{x}, two{x, 5u}, none{},
		c{x, x + 1u}, d{x, 9u}, m{float2(1.0f, 2.0f), float2(3.0f, 4.0f)}, last(s + 1u) {}
	S() : S{100u} {}
};
struct O { uint a; uint b; O(uint x) : b{x + 2u}, a(x + 1u) {} };
template <typename T> struct W { T v; uint n; W(T x) : v{x}, n{} {} };
struct U { uint a; template <typename T> U(T x) : a{uint(x)} {} };
kernel void constructor_braced_members(device const uint *in [[buffer(0)]], device uint *o [[buffer(1)]],
	uint g [[thread_position_in_grid]])
{
	uint x = in[g] & 0xffu;
	device uint *p = o + g * 8;
	S s(x);
	S t;
	O q(x);
	W<uint> w(x);
	U u(2.5f);
	p[0] = s.s + s.zero * 1000u + uint(s.f.x + s.f.y * 10.0f) * 100u;
	p[1] = s.p.x + s.p.y * 1000u + s.n.p.x * 10u + s.n.p.y * 100u + s.n.z * 10000u;
	p[2] = s.one.v + s.two.v * 1000u + s.none.v * 100000u;
	p[3] = s.c[0] + s.c[1] * 1000u + s.c[2] * 100000u + s.d[0] + s.d[1] * 10u;
	p[4] = uint(s.m[0][1] * 10.0f + s.m[1][0]) + s.last * 1000u;
	p[5] = t.s + t.last * 1000u;
	p[6] = q.a + q.b * 1000u;
	p[7] = w.v + w.n * 1000u + u.a * 100000u;
}
