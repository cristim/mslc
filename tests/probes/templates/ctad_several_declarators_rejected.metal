// EXPECT: error several declarators
// Each would have to deduce the same type.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_several_declarators_rejected(device float *out [[buffer(0)]]) {
	P p(1u, 2u), q(3.0f, 4.0f); out[0] = p.a + q.a;
}
