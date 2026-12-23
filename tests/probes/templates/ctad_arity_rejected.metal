// EXPECT: error takes 1 arguments
// No constructor takes so few.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_arity_rejected(device float *out [[buffer(0)]]) {
	P p(1u); out[0] = p.a;
}
