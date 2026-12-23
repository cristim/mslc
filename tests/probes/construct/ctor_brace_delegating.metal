// EXPECT: valid
// DISASM: OpFunctionCall
// A delegating initialiser in braces beside braced members and an empty body; clang++ gives 1.
struct S { uint a; S(uint x) : a{x} {} S() : S{1u} {} };
kernel void ctor_brace_delegating(device uint *o [[buffer(0)]]) {
	S s;
	o[0] = s.a;
}
