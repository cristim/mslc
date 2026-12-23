// EXPECT: error no matching function for call to "S::S"
// clang++: no constructor takes three arguments.
struct S { float x; S(float a) : x(a) {} S(float a, float b) : x(a + b) {} };
kernel void ctor_overload_no_match_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(in[0], in[1], in[2]); out[0] = s.x;
}
