// EXPECT: error a copy constructor beside another constructor is not lowered yet
// C++ takes this; a copy does not run the constructor everywhere yet (#559).
struct S { float x; S(float a) : x(a) {} S(thread const S &o) : x(o.x + 1.0f) {} };
kernel void ctor_copy_beside_another_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S a(in[0]); S b = a; out[0] = b.x;
}
