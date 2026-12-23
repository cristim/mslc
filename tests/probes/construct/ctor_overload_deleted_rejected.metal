// EXPECT: error call to the deleted constructor "S::S(int)"
// clang++: the deleted constructor is the best match, so the call is ill-formed.
struct S { float x; S(float a) : x(a) {} S(int a) = delete; };
kernel void ctor_overload_deleted_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s(3); out[0] = s.x + in[0];
}
