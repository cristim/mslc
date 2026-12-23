// EXPECT: valid
// DISASM: OpFunctionCall
// A class template's instance has the same overload set. clang++ -std=c++17 gives 60 21 34 for out[0..2] with
// in = {2, 1, 3, 4}.
template <typename T> struct Box {
	T v;
	Box() : v(T(6)) {}
	Box(T x) : Box(x, T(1)) {}
	Box(T x, T y) : v(x * T(10) + y) {}
};
kernel void ctor_overload_class_template(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	Box<float> a;
	Box<float> b(in[0]);
	Box<float> c{in[2], in[3]};
	out[0] = a.v * 10.0f;
	out[1] = b.v;
	out[2] = c.v;
}
