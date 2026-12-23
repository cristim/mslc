// EXPECT: error needs its arguments
// An array of a deduced class is ill-formed.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_array_rejected(device float *out [[buffer(0)]]) {
	P p[2]; out[0] = 0.0f;
}
