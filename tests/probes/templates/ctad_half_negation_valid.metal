// EXPECT: valid
// An operator on a half keeps it a half: it is not promoted to an int. Sizes are clang++ -std=c++17 ones.
template <typename T> struct P { T a; P(T x) : a(x) {} };
kernel void ctad_half_negation_valid(device uint *out [[buffer(0)]]) {
	half h = half(0.5f); P p(-h); P q(+h); P r(h * h);
	static_assert(sizeof(p) == 2 && sizeof(q) == 2 && sizeof(r) == 2, "half");
	out[0] = uint(float(p.a) * -8.0f) + uint(float(q.a) * 80.0f) + uint(float(r.a) * 800.0f);
}
