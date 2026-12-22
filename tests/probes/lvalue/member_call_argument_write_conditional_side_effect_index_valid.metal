// EXPECT: valid
// DISASM-MATCH: = OpPhi %_struct_[0-9]+ [^=]+= OpFunctionCall %uint
// Refs cristim/mslc#550: an arm's index steps once, in the branch that is taken, and the arm is loaded after the
// arguments. out[0] is 221: i is 1, and get reads the 2 that bump left in a[0]. out[1] is 20110: u0 and u1 step
// once, u2 never.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
};
uint advance(thread uint &i) { i += 1u; return 0u; }

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C a[2] = { { 1u }, { 5u } };
	uint i = 0u;
	out[0] = (g < 64u ? a[i++] : a[1]).get(a[0].bump(1u)) * 10u + i;
	C b[2] = { { 2u }, { 7u } };
	uint u0 = 0u;
	uint u1 = 0u;
	uint u2 = 0u;
	const uint r = (u0 == 0u ? b[advance(u1)] : b[advance(u2)]).get(advance(u0));
	out[1] = r * 1000u + u0 * 100u + u1 * 10u + u2;
}
