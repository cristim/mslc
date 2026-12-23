// EXPECT: valid
// DISASM-NOT: OpConstant %uint 500
// A local that every return in its scope names is elided, as is a temporary; clang++ gives 1 and 2.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q one(bool c) { if (c) { return Q(); } Q r; r.a = 1u; if (c) return r; return (r); }
Q two() { Q r; r.a = 2u; return r; }
Q three() { return two(); }
kernel void ctor_return_local_elided(device uint *o [[buffer(0)]]) {
	o[0] = one(o[2] == 7u).a;
	o[1] = three().a;
}
