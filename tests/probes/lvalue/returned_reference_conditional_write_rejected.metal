// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: either arm is a returned reference, and bump writes what one refers to.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint operator+(uint x) const { return v * 10u + x; }
};
const thread C &same(const thread C &c) { return c; }

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C c = { 1u };
	C e = { 5u };
	out[g] = (g < 8u ? same(c) : same(e)).get(c.bump(1u));
}
