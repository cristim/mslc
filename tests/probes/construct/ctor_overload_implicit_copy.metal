// EXPECT: valid
// DISASM: OpFunctionCall
// The implicit copy constructor competes with the declared ones ([class.copy.ctor]) in every form.
// clang++ -std=c++17 gives 20 for out[0] with in[0] = 2.
struct S {
	float x;
	S(float a) : x(a) {}
	S(float a, float b) : x(a + b) {}
};
kernel void ctor_overload_implicit_copy(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S a(in[0]);
	S b(a);
	S c{b};
	S d = {c};
	S e = S(d);
	out[0] = a.x + b.x * 2.0f + c.x + d.x + e.x * 2.0f + S{e}.x * 3.0f;
}
