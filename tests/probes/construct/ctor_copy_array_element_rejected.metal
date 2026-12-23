// EXPECT: error which has a copy constructor to run
// C++ copies into each element of a braced list.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
kernel void ctor_copy_array_element_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	Q a[2] = {q, q};
	o[0] = a[1].a;
}
