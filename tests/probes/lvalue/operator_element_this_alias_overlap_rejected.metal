// EXPECT: error passes the same variable through two reference parameters
// Two mutable references aliasing the same element *this (through a local reference) are refused.
struct Z {
	uint x;
	uint y;
	static uint both(thread Z &a, thread Z &b) { a.y += 1u; return b.y; }
	thread uint &operator[](uint i) {
		thread Z &r = *this;
		x = both(r, *this);
		return y;
	}
};
kernel void operator_element_this_alias_overlap_rejected(device uint *o [[buffer(0)]]) {
	Z a[2] = { { 1u, 5u }, { 2u, 7u } };
	a[1][1u] = 50u;
	o[0] = a[1].x;
}
