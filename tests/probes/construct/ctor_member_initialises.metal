// EXPECT: valid
// DISASM: OpFunctionCall
// DISASM-NOT: OpConstant %uint 500
// A member initialiser initialises: the operator= of the member is not run. clang++ -std=c++17 gives 4 for o[0].
struct V { uint x; V(uint a) : x(a) {} void operator=(V v) { x = v.x + 500u; } };
struct H { V v; H(V p) : v(p) {} };
kernel void ctor_member_initialises(device uint *o [[buffer(0)]]) {
	H h(V(4u));
	o[0] = h.v.x;
}
