// EXPECT: valid
// Refs cristim/mslc#551: nothing that can change the object referred to runs after the copy: a write of another object, a const
// member, and a write before the call that returns the reference. out[0..3] are 16, 21, 22 and 27.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint operator+(uint x) const { return v * 10u + x; }
};
const thread C &same(const thread C &c) { return c; }
uint read(uint x, const thread C &c) { return c.v * 10u + x; }

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C c = { 1u };
	C e = { 5u };
	out[0] = same(c).get(e.bump(1u));
	out[1] = same(c).get(c.get(1u));
	out[2] = read(c.bump(1u), same(c));
	uint m = 0u;
	out[3] = same(c).get(m++) + e.bump(1u);
}
