// EXPECT: error recursive call
// C++17: a constructor that delegates to itself is ill-formed, no diagnostic required.
struct S { float x; S(float a) : S(a, a) {} S(float a, float b) : S(a + b) {} };
kernel void ctor_delegating_cycle_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(in[0]); out[0] = s.x;
}
