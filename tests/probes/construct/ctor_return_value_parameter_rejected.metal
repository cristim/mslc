// EXPECT: error parameter passed by value
// C++ copies out of the parameter, giving 2; a copy into one from an lvalue is not run (#559).
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 1u) {} };
Q same(Q x) { return x; }
Q make() { Q q; q.a = 1u; return q; }
kernel void ctor_return_value_parameter_rejected(device uint *o [[buffer(0)]]) {
	o[0] = same(make()).a;
}
