// EXPECT: error a conditional with one temporary arm
// C++ copies the other arm into the result.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q make(uint a) { Q r; r.a = a; return r; }
kernel void ctor_copy_conditional_value_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = o[1];
	o[0] = (o[2] > 0u ? q : make(4u)).a;
}
