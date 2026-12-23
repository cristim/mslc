// EXPECT: error cannot tell the type of argument 1
// An auto local hides what the parser knows of its type.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_auto_argument_rejected(device float *out [[buffer(0)]]) {
	auto x = 1.0f; P p(x, x); out[0] = p.a;
}
