// EXPECT: valid
// DISASM: OpFunctionCall
// C++17 [class.base.init]/13: members are initialised in declaration order, in either form; clang++ gives 4 and 5.
struct S { uint a; uint b; S(uint x) : b{a + 1u}, a(x + 1u) {} };
kernel void ctor_brace_mixed_declaration_order(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a;
	o[1] = s.b;
}
