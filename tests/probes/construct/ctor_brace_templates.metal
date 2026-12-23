// EXPECT: valid
// DISASM: OpFunctionCall
// A constructor template and a class template take braced initialisers; clang++ gives 2 and 3.
struct U { uint a; template <typename T> U(T x) : a{uint(x)} {} };
template <typename T> struct W { T v; W(T x) : v{x} {} };
kernel void ctor_brace_templates(device uint *o [[buffer(0)]]) {
	U u(2.5f);
	W<uint> w(3u);
	o[0] = u.a;
	o[1] = w.v;
}
