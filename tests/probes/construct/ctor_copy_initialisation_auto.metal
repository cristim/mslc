// EXPECT: valid
// DISASM: OpConstant %uint 500
// auto, several declarators and a for-init copy too.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
struct H { Q q; };
Q make(uint a) { Q r; r.a = a; return r; }
kernel void ctor_copy_initialisation_auto(device uint *o [[buffer(0)]]) {
	H h;
	h.q.a = 1u;
	auto r = h.q;
	Q s = make(2u), u = r;
	for (Q t = r; t.a < 1200u; t.a += 100u) {
		o[0] = t.a + s.a + u.a;
	}
}
