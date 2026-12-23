// EXPECT: error through a constructor template is not lowered
// A constructor template would have to be deduced too.
template <typename T> struct Q { T a; template <typename U> Q(T x, U y) : a(x) {} };
kernel void ctad_constructor_template_rejected(device float *out [[buffer(0)]]) {
	Q q(1u, 2); out[0] = q.a;
}
