// EXPECT: valid
// DISASM: OpConstant %uint 500
// A variable initialised with = from an lvalue is copied; clang++ -std=c++17 gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
kernel void ctor_copy_initialisation(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	const Q r = q;
	o[0] = r.a;
}
