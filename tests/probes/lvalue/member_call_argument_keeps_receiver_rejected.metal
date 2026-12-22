// EXPECT: error side effect
// A member call in an argument of a member template replaced the receiver already evaluated for it, so the
// receiver was evaluated again and j++ ran twice.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	template <typename T> uint gett(T x) const { return v * 10u + uint(x); }
};

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C a[2] = { { g }, { 5u } };
	uint j = 0u;
	out[g] = a[j++].gett(a[1].bump(1u)) * 10u + j;
}
