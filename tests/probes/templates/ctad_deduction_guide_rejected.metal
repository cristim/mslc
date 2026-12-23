// EXPECT: error a deduction guide is not lowered
// A guide with a template header.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
template <typename T> P(T) -> P<T>;
kernel void ctad_deduction_guide_rejected(device float *out [[buffer(0)]]) {
	out[0] = 0.0f;
}
