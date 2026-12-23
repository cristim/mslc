// EXPECT: error call to the deleted constructor "S::S()"
// clang++: the default constructor is deleted.
struct S { float x; S() = delete; S(float a) : x(a) {} };
kernel void ctor_deleted_default_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s; out[0] = s.x;
}
