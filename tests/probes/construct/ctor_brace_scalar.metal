// EXPECT: valid
// DISASM: OpFunctionCall
// C++17 [dcl.init.list]/3: "a{x}" takes x and "b{}" is zero; clang++ -std=c++17 gives 3.
struct S { uint a; uint b; S(uint x) : a{x}, b{} {} };
kernel void ctor_brace_scalar(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a + s.b;
}
