// EXPECT: valid
// DISASM: OpFunctionCall
// "a{x}" is direct-list-initialisation, so an explicit constructor takes it; clang++ gives 4.
struct K { uint v; explicit K(uint a) : v(a + 1u) {} };
struct S { K a; S(uint x) : a{x} {} };
kernel void ctor_brace_explicit_constructor(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a.v;
}
