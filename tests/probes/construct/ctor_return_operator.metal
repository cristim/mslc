// EXPECT: valid
// DISASM: OpConstant %uint 500
// An operator returning its reference parameter copies it; clang++ -std=c++17 gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q operator+(thread const Q &x, uint k) { return x; }
kernel void ctor_return_operator(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	o[0] = (q + 1u).a;
}
