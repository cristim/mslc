// EXPECT: valid
// The commas inside the angle brackets of a default argument do not end it. clang++ gives the same sizes.
template <typename T, typename U = uint> struct P { T a; U b; P(T x, uint2 o = vec<uint, 2>(1u), U y = U(1)) : a(x), b(y) {} };
kernel void ctad_default_with_commas_valid(device uint *out [[buffer(0)]]) {
	P p(1u); P q(1u, uint2(1u), 2.5f);
	static_assert(sizeof(p) == 8 && sizeof(q) == 8, "deduced");
	out[0] = p.a + uint(p.b) + uint(q.b * 2.0f);
}
