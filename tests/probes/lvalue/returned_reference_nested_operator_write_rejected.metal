// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: w[1][0] is a reference that bump writes: 44.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint wm(thread C &b) const { b.v += 1u; return v; }
};
struct W { C m[2]; thread C &operator[](uint i) { return m[i]; } };
struct WM { W m[2]; thread W &operator[](uint i) { return m[i]; } };
uint rd(const thread C &c, uint x) { return c.v * 10u + x; }

kernel void k(device uint* out [[buffer(0)]]) {
	WM w = { { { { { 1u }, { 2u } } }, { { { 3u }, { 4u } } } } };
	out[0] = rd(w[1][0], w.m[1].m[0].bump(1u));
}
