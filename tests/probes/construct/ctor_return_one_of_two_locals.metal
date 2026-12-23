// EXPECT: valid
// DISASM: OpConstant %uint 500
// clang++ elides neither of two locals returned from one scope, so it gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q pick(bool c) { Q x; x.a = 1u; Q y; y.a = 2u; if (c) return x; return y; }
kernel void ctor_return_one_of_two_locals(device uint *o [[buffer(0)]]) {
	o[0] = pick(o[1] == 0u).a;
}
