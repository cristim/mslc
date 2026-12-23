// EXPECT: error which has a copy constructor to run
// C++ copies into the parameter; master left that out, and returned 1 for 2.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
uint read(Q x) { return x.a; }
kernel void ctor_copy_by_value_argument_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	o[0] = read(q);
}
