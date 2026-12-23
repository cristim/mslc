// EXPECT: error conflicting types for the parameter
// Two arguments that deduce different types.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_conflicting_rejected(device float *out [[buffer(0)]]) {
	P p(1u, 2.0f); out[0] = p.a;
}
