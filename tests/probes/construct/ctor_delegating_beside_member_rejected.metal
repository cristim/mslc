// EXPECT: error a delegating initialiser must be the only one
// clang++: an initialiser for a delegating constructor must appear alone.
struct S { float x; S(float a) : x(a) {} S(float a, float b) : S(a), x(b) {} };
kernel void ctor_delegating_beside_member_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(in[0]); out[0] = s.x;
}
