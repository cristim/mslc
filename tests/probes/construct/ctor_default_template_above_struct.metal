// EXPECT: valid
// DISASM: OpConstant %uint 501
// DISASM: OpFunctionCall
// A type that is a template parameter, declared below the template. clang++ -std=c++17 gives 501 for o[0].
template <typename T> uint f(uint q) { T b; return b.x + q; }
struct A { uint x; A() : x(501u) {} };
kernel void ctor_default_template_above_struct(device uint *o [[buffer(0)]]) {
	o[0] = f<A>(o[1]);
}
