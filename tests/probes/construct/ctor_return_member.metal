// EXPECT: valid
// DISASM: OpConstant %uint 500
// Returning a member copies it; clang++ -std=c++17 gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
struct H { Q q; Q get() const { return q; } };
kernel void ctor_return_member(device uint *o [[buffer(0)]]) {
	H h;
	h.q.a = 1u;
	o[0] = h.get().a;
}
