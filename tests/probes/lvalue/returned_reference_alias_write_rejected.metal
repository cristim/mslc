// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: bump writes c through another name.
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
	thread C &r = c;
	out[g] = same(c).get(r.bump(1u));
}
