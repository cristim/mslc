// EXPECT: valid
// DISASM: OpFunctionCall
// DISASM: OpConstant %float 11
// DISASM: OpConstant %float 13
// DISASM-NOT: OpConstant %float 17
// C++17 [over.match.ctor]: each construction chooses among all constructors by its arguments, the int one never.
// clang++ -std=c++17 gives 11 13 24 35 for out[0..3] with in = {1, 2}.
struct S {
	float x;
	S() : x(0) {}
	S(float a) : x(a * 11.0f) {}
	S(float a, float b) : x(a * 13.0f * b * 0.5f) {}
	S(int a) : x(float(a) * 17.0f) {}
};
static float read(S s) { return s.x; }
static S make(float a, float b) { return S(a, b); }
kernel void ctor_overload_by_arguments(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S a(in[0]);
	S b{in[0], in[1]};
	S c = {in[1]};
	S d;
	d = make(in[0], in[1]);
	out[0] = a.x;
	out[1] = b.x;
	out[2] = read(S(in[0])) + read(S{in[0], in[1]});
	out[3] = d.x + c.x;
}
