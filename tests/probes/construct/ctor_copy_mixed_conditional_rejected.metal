// EXPECT: error may or may not be a temporary
// C++ runs the copy constructor for one arm only.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 1u) {} };
Q mk(uint x) { Q q; q.a = x; return q; }
kernel void ctor_copy_mixed_conditional_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = o[1];
	Q b(o[2] > 0u ? q : mk(4u));
	o[0] = b.a;
}
