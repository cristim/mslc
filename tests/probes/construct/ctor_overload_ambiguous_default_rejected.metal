// EXPECT: error the default constructor of "S" is ambiguous
// clang++: S() and S(float = 1) both take no arguments.
struct S { float x; S() {} S(float a = 1) : x(a) {} };
kernel void ctor_overload_ambiguous_default_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s; out[0] = s.x;
}
