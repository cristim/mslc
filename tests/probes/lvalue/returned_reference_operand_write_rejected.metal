// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: the index writes h after sh(h) copied it: 71.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint wm(thread C &b) const { b.v += 1u; return v; }
};
struct H { uint k[2]; C arr[2]; };
const thread H &sh(const thread H &h) { return h; }
uint rd(const thread C &c, uint x) { return c.v * 10u + x; }

kernel void k(device uint* out [[buffer(0)]]) {
	H h = { { 4u, 5u }, { { 2u }, { 3u } } };
	out[0] = rd(sh(h).arr[(h.arr[0].v = 7u, 0u)], 1u);
}
