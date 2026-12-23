// EXPECT: error cannot tell the type of argument 1
// A call is not typed while parsing, so it deduces nothing.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
float f(float x) { return x; }
kernel void ctad_unknown_argument_rejected(device float *out [[buffer(0)]]) {
	P p(f(1.0f), 2.0f); out[0] = p.a;
}
