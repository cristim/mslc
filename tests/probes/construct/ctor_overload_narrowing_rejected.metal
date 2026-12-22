// EXPECT: error cannot be narrowed to an integer
// C++17 [dcl.init.list]: braces forbid float to int.
struct S { float x; S(int a) : x(a) {} S(int a, int b) : x(a + b) {} };
kernel void ctor_overload_narrowing_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s{in[0]}; out[0] = s.x;
}
