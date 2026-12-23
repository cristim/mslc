// EXPECT: error a deduction guide is not lowered
// A guide without one.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
P(int) -> P<float>;
kernel void ctad_plain_deduction_guide_rejected(device float *out [[buffer(0)]]) {
	out[0] = 0.0f;
}
