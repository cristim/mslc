// EXPECT: valid
// DISASM: OpConstant %uint 500
// Returning a reference parameter copies it; clang++ -std=c++17 gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q same(thread const Q &x) { return x; }
kernel void ctor_return_reference_parameter(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	o[0] = same(q).a;
}
