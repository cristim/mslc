// EXPECT: valid
// DISASM: OpFunctionCall
// "member(args)" in a constructor template picks a constructor by overload resolution; clang++ gives 4 32 7.
struct K { uint v; K() : v(7u) {} K(uint a) : v(a + 1u) {} K(uint a, uint b) : v(a * 10u + b) {} };
struct S { K a; K b; K c; template<typename T> S(T x) : a(x), b(x, 2u), c() {} };
kernel void ctor_brace_template_parentheses(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a.v;
	o[1] = s.b.v;
	o[2] = s.c.v;
}
