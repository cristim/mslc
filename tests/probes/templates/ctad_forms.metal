// EXPECT: valid
// Class template argument deduction (C++17 [over.match.class.deduct], MSL 1.5) from the constructor of the
// primary template, and the copy candidate. Every size is clang++ -std=c++17's for the same code.
template <typename T> struct P {
	T a;
	T b;
	P(T x, T y) : a(x), b(y) {}
	P doubled() const { P r(a + a, b + b); return r; }
};
template <typename T = float, typename U = uint> struct D {
	T t;
	U u;
	D(T x, U y = U(7)) : t(x), u(y) {}
};
template <typename T = half> struct Z { T v; Z() : v(T(3)) {} };
template <typename T> struct R { T v; R(thread const T &x) : v(x) {} };
template <typename T> struct M { T v; uint n; M(T x, uint count) : v(x), n(count) {} };
template <typename T> struct A { T x; };
template <typename T> struct Box { T v; Box(T x) : v(x) {} };
struct S { ushort s[2]; };
template <typename T> constant constexpr T two = T(2);
template <typename T> uint helper(T x) {
	P p(x, x);
	Box b(p);
	Box c{b};
	return uint(sizeof(p) + sizeof(c));
}

kernel void ctad_forms(device uint *out [[buffer(0)]], device const uint *in [[buffer(1)]]) {
	P p(1u, 2u);
	P q{1.0f, 2.0f};
	P r = P(two<half>, two<half>);
	P s = {two<ushort>, two<ushort>};
	const P t(in[0], in[1]);
	static_assert(sizeof(p) == 8 && sizeof(q) == 8 && sizeof(r) == 4 && sizeof(s) == 4 && sizeof(t) == 8, "forms");
	P copy(p);
	P assigned = p;
	P braced{p};
	Box boxed(1u);
	Box again(boxed);
	Box nested(p);
	static_assert(sizeof(copy) == 8 && sizeof(assigned) == 8 && sizeof(braced) == 8 && sizeof(again) == 4
		&& sizeof(nested) == 8, "a copy is the same type");
	D d(1u);
	D e(1.0f, two<half>);
	Z z;
	Z z2{};
	static_assert(sizeof(d) == 8 && sizeof(e) == 8 && sizeof(z) == 2 && sizeof(z2) == 2, "defaults");
	R reference(p.a);
	M m(two<half>, 3);
	A<uint> aggregate = {5u};
	A copied = aggregate;
	static_assert(sizeof(reference) == 4 && sizeof(m) == 8 && sizeof(copied) == 4, "parameter forms");
	S local = {{1, 2}};
	P member(local.s[0], local.s[1]);
	P sum(p.a + 1u, in[1] * 2u);
	P promoted(local.s[0] + local.s[1], 'a' - 1);
	static_assert(sizeof(member) == 4 && sizeof(sum) == 8 && sizeof(promoted) == 8, "argument types");
	uint v = 0u;
	if (P w(3u, 4u); w.a < w.b) {
		v = w.doubled().b;
	}
	{
		uint Box = 3u;
		v += Box;
	}
	out[0] = v + P(1u, 2u).b + P{3u, 4u}.a + d.u + assigned.b + braced.a + again.v + nested.v.b + reference.v
		+ m.n + copied.x + helper(1u) + uint(copy.a + t.a + member.a + sum.a) + uint(promoted.a);
	out[1] = uint(q.b + float(r.a) + float(e.u) + float(z.v) + float(z2.v)) + uint(s.a);
}
