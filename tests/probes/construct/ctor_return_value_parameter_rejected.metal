// EXPECT: error parameter passed by value
// C++ copies into the parameter and again out of it, giving 3; the copy into it is not run (#559).
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 1u) {} };
Q same(Q x) { return x; }
kernel void ctor_return_value_parameter_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	o[0] = same(q).a;
}
