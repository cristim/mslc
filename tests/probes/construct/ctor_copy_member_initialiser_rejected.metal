// EXPECT: error which has a copy constructor to run
// C++ copies the member of H.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
struct H { Q q; };
struct W { H h; W(thread const H &from) : h(from) {} };
kernel void ctor_copy_member_initialiser_rejected(device uint *o [[buffer(0)]]) {
	H h;
	h.q.a = 1u;
	W w(h);
	o[0] = w.h.q.a;
}
