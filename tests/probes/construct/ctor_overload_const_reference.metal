// EXPECT: valid
// DISASM: OpConstant %float 11
// DISASM: OpConstant %float 13
// Constructors that differ only in const: a non-const variable takes the plain reference, a const one and a
// temporary the const one. clang++ -std=c++17 gives 12 15 17 for out[0..2] with in[0] = 1.
struct S {
	float x;
	S(thread float &a) : x(a + 11.0f) {}
	S(const thread float &a) : x(a + 13.0f) {}
};
kernel void ctor_overload_const_reference(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	float m = in[0];
	const float c = in[0] + 1.0f;
	out[0] = S(m).x;
	out[1] = S(c).x;
	out[2] = S(m + 3.0f).x;
}
