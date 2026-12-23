// EXPECT: error has no default and is not deduced
// A parameter that no constructor parameter names.
template <typename T, typename U> struct W { T a; W(T x) : a(x) {} };
kernel void ctad_undeduced_rejected(device float *out [[buffer(0)]]) {
	W w(1u); out[0] = w.a;
}
