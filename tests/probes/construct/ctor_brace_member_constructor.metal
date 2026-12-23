// EXPECT: valid
// DISASM: OpFunctionCall
// C++17 [over.match.list]: the braces pick the constructor; clang++ gives 4 35 7.
struct V { uint v; V() : v{7u} {} V(uint a) : v{a + 1u} {} V(uint a, uint b) : v{a * 10u + b} {} };
struct S { V a; V b; V c; S(uint x) : a{x}, b{x, 5u}, c{} {} };
kernel void ctor_brace_member_constructor(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a.v;
	o[1] = s.b.v;
	o[2] = s.c.v;
}
