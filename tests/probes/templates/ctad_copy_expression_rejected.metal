// EXPECT: error a copy written as
// A copy in an expression is refused.
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void ctad_copy_expression_rejected(device float *out [[buffer(0)]]) {
	P p(1u, 2u); out[0] = P(p).a;
}
