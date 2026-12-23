// EXPECT: valid
// Refs cristim/mslc#551: nothing writes what is referred to: a pointer local read through a returned reference, and a mutable
// operator[] that only returns a place. out[0] is 11, out[1] is 166, out[2] is 11.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint wm(thread C &b) const { b.v += 1u; return v; }
};
const thread C &same(const thread C &c) { return c; }
uint rd(const thread C &c, uint x) { return c.v * 10u + x; }
struct W { C m[2]; thread C &operator[](uint i) { return m[i]; } };
struct WM { W m[2]; thread W &operator[](uint i) { return m[i]; } };
uint ro(thread C &c) { return c.v; }
uint swp(const thread C &a, const thread C &b, uint x) { return a.v * 100u + b.v * 10u + x; }

kernel void k(device uint* out [[buffer(0)]]) {
	C a[2] = { { 1u }, { 5u } };
	thread C *p = a;
	out[0] = rd(same(p[0]), 1u);
	W w = { { { 1u }, { 5u } } };
	out[1] = rd(w[0], w[1].v) + swp(w[0], w[1], 1u);
	C c = { 1u };
	out[2] = same(c).get(ro(c));
}
