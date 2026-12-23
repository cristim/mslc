// EXPECT: valid
// DISASM: OpFunctionCall
// DISASM: OpConstant %float 100
// A delegating constructor may name one declared below it, and a member initialiser chooses a constructor of the
// member's type. clang++ -std=c++17 gives 103 6 7 for out[0..2] with in = {1, 2, 3}.
struct Ray {
	float o;
	float t;
	Ray() : Ray(0.0f, 5.0f) {}
	Ray(float a) : Ray(a, 100.0f) {}
	Ray(float a, float m) : o(a), t(m) {}
};
struct Pair {
	Ray first;
	Ray second;
	Pair(float a, float b) : first(a, b), second() {}
	Pair(Ray r) : first(r), second(r.t) {}
};
kernel void ctor_overload_delegating(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	Ray r(in[2]);
	Pair p(in[0], in[1]);
	Pair q{Ray(in[2], in[2])};
	out[0] = r.o + r.t;
	out[1] = p.first.o + p.second.t;
	out[2] = q.first.o + q.second.o + p.second.o + in[0];
}
