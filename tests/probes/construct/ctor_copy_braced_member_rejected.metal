// EXPECT: error which has a copy constructor to run
// C++ copies into the member of a braced list.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
struct H { Q q; };
kernel void ctor_copy_braced_member_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	H h = {q};
	o[0] = h.q.a;
}
