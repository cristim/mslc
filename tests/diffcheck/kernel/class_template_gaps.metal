// Member function templates that write their object, sizeof of a class template instance only the call names, and
// array<T, N> as a class template argument (cristim/mslc#548). Each result is a produced value, so a write that
// lands in a copy, a wrong overload or a wrong size differs from Apple. Every value is a uint.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=11 cases=2 elems=256

struct C {
	uint v;
	template <typename T> void add(T x) { v += uint(x); }
	template <typename T> uint next(T x) { add(x); this->add<uint>(1u); return v; }
	template <typename T> static uint twice(T x) { return uint(x) * 2u; }
	template <typename T> thread C &chain(T x) thread { v *= uint(x); return *this; }
	uint bump() { add(2u); return v; }
	uint pick(uint x) const { return x + 100u; }
	template <typename T> uint pick(T x) const { return uint(x) + 200u; }
	template <typename T> uint side(T x) const { return 300u; }
	template <typename T> uint side(T x) { v += uint(x); return 400u; }
};
struct H { C inner; };

template <typename T> struct B { T v; T w; };
struct A { uint v; template <typename U> void set(U x) { v = uint(x) + 1u; } };
template <typename T> struct Acc { T v; template <typename U> void add(U x) { v += T(x); } };
template <typename T> uint bytesBoth(T x) { return uint(sizeof(T) * 100 + sizeof(x)); }
template <typename T, int N> struct W { B<array<T, N>> b; };
template <typename T> uint bytes(B<T> b) { return uint(sizeof(T)); }

kernel void class_template_gaps(
	device const uint *seed [[buffer(0)]], device uint *out [[buffer(1)]],
	uint i [[thread_position_in_grid]])
{
	const uint x = seed[i] & 1023u;
	C c = { x };
	c.add(2.5f);
	c.add<uint>(3.5f);
	C e[2] = { { x }, { x + 1u } };
	e[i & 1u].add(7u);
	H h = { { x } };
	h.inner.add(9u);
	out[i * 16u + 0u] = c.v;
	out[i * 16u + 1u] = e[0].v * 1000u + e[1].v;
	out[i * 16u + 2u] = h.inner.v;
	out[i * 16u + 3u] = c.next(4u);
	out[i * 16u + 4u] = h.inner.bump();
	out[i * 16u + 5u] = C::twice(x);
	const uint chained = c.chain(3u).v;
	out[i * 16u + 6u] = chained * 7u + c.v;
	out[i * 16u + 7u] = c.pick(x) * 1000u + c.pick(1);
	const uint sided = c.side(5u);
	out[i * 16u + 8u] = sided * 10000u + c.v;
	Acc<uint> acc = { x };
	acc.add(2.9f);
	out[i * 16u + 9u] = acc.v;
	A a = { 0u };
	a.set(x);
	out[i * 16u + 10u] = a.v;
	out[i * 16u + 11u] = bytesBoth(B<uint>{ 1u, 2u }) + bytesBoth(B<B<uint>>{}) * 10000u;
	B<array<uint, 2>> p = { { x, 1u }, { 2u, 3u } };
	B<array<uint, 3>> q = { { 4u, 5u, x }, { 6u, 7u, 8u } };
	B<array<array<uint, 2>, 3>> n = {};
	W<uint, 4> w = {};
	n.v[2][1] = x;
	w.b.w[3] = x + 2u;
	out[i * 16u + 12u] = p.v[0] + p.w[1] * 10u + q.v[2] + q.w[0] * 100u;
	out[i * 16u + 13u] = n.v[2][1] + w.b.w[3];
	out[i * 16u + 14u] = bytes(p) + bytes(q) * 100u + bytes(n) * 10000u;
	out[i * 16u + 15u] = uint(sizeof(p) + sizeof(q) * 100u);
}
