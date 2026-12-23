// Class template argument deduction and variable templates (cristim/mslc#553). Each result is a produced value,
// so a wrong deduced type (another overload), a wrong constant or a copy read as a new object differs from Apple.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=13 cases=2 elems=256

template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
template <typename T = float, typename U = uint> struct D { T t; U u; D(T x, U y = U(7)) : t(x), u(y) {} };
template <typename T> struct Box { T v; Box(T x) : v(x) {} };
template <typename T> struct M { T v; uint n; M(T x, uint count) : v(x), n(count) {} };

template <typename T> constant constexpr T two = T(2);
template <typename T> constant constexpr T four = two<T> + two<T>;
template <int N> constant constexpr int square = N * N;
template <int N = 5> constant constexpr uint dflt = N;
template <typename T> constant constexpr uint bytes = sizeof(T);
constant constexpr float base = 10.0f;
template <typename T> constant constexpr T fromBase = T(base);

uint kindOf(uint) { return 1u; }
uint kindOf(int) { return 2u; }
uint kindOf(float) { return 3u; }
uint kindOf(half) { return 4u; }
uint kindOf(ushort) { return 5u; }
uint kindOf(bool) { return 6u; }

template <typename T> uint inTemplate(T x) {
	P p(x, T(x + two<T>));
	T items[four<T>];
	items[3] = p.b;
	return uint(items[3]) + uint(sizeof(items)) * 1000u;
}

kernel void ctad_variable_templates(
	device const uint *seed [[buffer(0)]], device uint *out [[buffer(1)]],
	uint i [[thread_position_in_grid]])
{
	const uint x = seed[i] & 1023u;
	const float f = float(seed[i + 16u] & 255u);
	P p(x, x + 1u);
	P q{f, f + 0.5f};
	P r = P(half(f), half(1.0));
	P s(ushort(x), two<ushort>);
	P c(p);
	c.a += 100u;
	Box b(p);
	Box again(b);
	again.v.a += 1000u;
	D d{int(x)};
	D e(f, half(f));
	M m(x < 500u, x);
	P mixed(int(s.a) + int(s.b), int(seed[i] & 7u) - 3);
	out[i * 16u + 0u] = p.a * 10000u + p.b + kindOf(p.a) * 10000000u;
	out[i * 16u + 1u] = uint((q.a + q.b) * 2.0f) + kindOf(q.a) * 10000u;
	out[i * 16u + 2u] = uint(r.a + r.b) + kindOf(r.a) * 10000u;
	out[i * 16u + 3u] = uint(s.a) + uint(s.b) * 10000u + kindOf(s.a) * 100000u;
	out[i * 16u + 4u] = c.a * 10000u + p.a;
	out[i * 16u + 5u] = again.v.a * 10000u + b.v.a;
	out[i * 16u + 6u] = uint(d.t) + d.u * 10000u + kindOf(d.t) * 1000000u + kindOf(d.u) * 10000000u;
	out[i * 16u + 7u] = uint(e.t) + uint(e.u) * 1000u + kindOf(e.u) * 10000000u;
	out[i * 16u + 8u] = m.n * 100u + uint(m.v) * 10u + kindOf(m.v);
	out[i * 16u + 9u] = uint(mixed.a + 10) * 100u + uint(mixed.b + 10) + kindOf(mixed.a) * 1000000u;
	out[i * 16u + 10u] = x * two<uint> + four<uint> * uint(square<-3>) + dflt<> * 1000u + dflt<9> * 100000u;
	out[i * 16u + 11u] = uint(two<float> * f) + uint(two<half>) * 10000u + bytes<float4> * 100000u;
	out[i * 16u + 12u] = kindOf(two<int>) + kindOf(two<float>) * 10u + kindOf(two<bool>) * 100u + kindOf(two<ushort>) * 1000u;
	out[i * 16u + 13u] = inTemplate(x) + inTemplate(int(x)) * 100000u;
	{
		const uint base = x;
		out[i * 16u + 14u] = uint(fromBase<float>) * 10000u + base + uint(fromBase<uint>) * 1000000u;
	}
	out[i * 16u + 15u] = P(x, 3u).a + P{x, 4u}.b * 10000u;
}
