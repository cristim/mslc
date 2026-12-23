// EXPECT: error brace initialization of S with declared constructors is not lowered yet
// C++ takes this; only a named type before the braces, or a variable, calls a constructor.
struct S { float x; S(float a) : x(a) {} static S make(float a) { return {a}; } };
kernel void ctor_overload_return_list_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	out[0] = S::make(in[0]).x;
}
