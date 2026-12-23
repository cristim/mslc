// EXPECT: valid
// DISASM: OpConstant %uint 500
// DISASM: OpFunctionCall
// A local of a for header is default-initialised. clang++ -std=c++17 gives 1001 for o[0].
struct A { uint x; A() : x(500u) {} };
kernel void ctor_default_for_header(device uint *o [[buffer(0)]]) {
	for (A a; a.x < 502u; a.x += 1u) {
		o[0] += a.x;
	}
}
