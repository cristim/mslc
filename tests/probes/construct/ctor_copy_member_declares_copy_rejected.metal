// EXPECT: error a member of which declares a copy constructor
// C++ gives 2; the member's copy constructor would not run (#559).
struct V { uint x; V() {} V(thread const V &o) : x(o.x + 1u) {} };
struct H { V v; H() {} H(uint a) { v.x = a; } };
kernel void ctor_copy_member_declares_copy_rejected(device uint *o [[buffer(0)]]) {
	H h(1u);
	H g(h);
	o[0] = g.v.x;
}
