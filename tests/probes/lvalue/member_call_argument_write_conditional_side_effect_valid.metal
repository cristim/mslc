// EXPECT: valid
// Refs cristim/mslc#550: the same object with arguments that only read keeps its order: out[0] is 11.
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
	out[0] = (g < 64u ? a[i++] : a[1]).get(a[0].v);
}
