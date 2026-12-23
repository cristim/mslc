// EXPECT: valid
// DISASM: OpFunctionCall
// A local reference to *this inside an element's operator[] keeps element aliasing without treating unrelated locals or disjoint fields as overlapping.
struct Z {
	uint x;
	uint y;
	static uint n(thread Z &a) { a.y += 1u; return a.y; }
	static uint mr(thread Z &a, thread uint &b) { a.y += 1u; b += 5u; return a.y; }
	static uint mr2(thread uint &a, thread uint &b) { a += 1u; b += 5u; return a; }
	thread uint &operator[](uint i) {
		thread Z &r = *this;
		uint t = 4u;
		x = mr2(r.x, t);
		mr2(r.x, r.y);
		x += mr(r, t);
		thread Z &q = r;
		x += mr2(q.x, t);
		x += n(*this);
		return y;
	}
};
kernel void operator_element_this_alias_disjoint(device uint *o [[buffer(0)]]) {
	Z a[2] = { { 1u, 5u }, { 2u, 7u } };
	a[1][1u] = 50u;
	o[0] = a[1].x;
	o[1] = a[1].y;
}
