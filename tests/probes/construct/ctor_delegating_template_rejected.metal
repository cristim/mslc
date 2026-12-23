// EXPECT: error a delegating constructor template is not lowered yet
// C++ takes this.
struct S { float x; S(float a, float b) : x(a + b) {} template <typename U> S(U a) : S(float(a), 1.0f) {} };
kernel void ctor_delegating_template_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(in[0]); out[0] = s.x;
}
