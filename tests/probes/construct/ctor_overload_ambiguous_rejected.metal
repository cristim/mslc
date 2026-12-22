// EXPECT: error call to "S::S" is ambiguous
// clang++: a float converts to int and to uint equally well.
struct S { float x; S(int a) : x(a) {} S(uint a) : x(a) {} };
kernel void ctor_overload_ambiguous_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(in[0]); out[0] = s.x;
}
