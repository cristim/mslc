// EXPECT: error name the object with a reference or a local first
// Refs cristim/mslc#550: the arm a[i++] cannot be loaded again, and bump writes it, so the value would be wrong.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
};

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C a[2] = { { 1u }, { 5u } };
	uint i = 0u;
	out[g] = (g < 64u ? a[i++] : a[1]).get(a[0].bump(1u));
}
