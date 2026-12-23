// EXPECT: error a member of which declares a copy constructor
// C++ gives 2; the member's copy constructor would not run (#559).
struct V { uint x; V() {} V(thread const V &o) : x(o.x + 1u) {} };
struct H { V v; };
H same(thread const H &h) { return h; }
kernel void ctor_return_member_copy_rejected(device uint *o [[buffer(0)]]) {
	H h;
	h.v.x = 1u;
	o[0] = same(h).v.x;
}
