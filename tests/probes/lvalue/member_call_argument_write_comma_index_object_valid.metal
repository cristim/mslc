// EXPECT: valid
// DISASM-MATCH: = OpLoad %_struct_[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %uint
// Refs cristim/mslc#550: the object of a user operator[] behind a comma is loaded after the index has written it:
// out[0] is 221 (x.v is 2, the index is 2, m is 1).
#include <metal_stdlib>
using namespace metal;

struct X {
	uint v;
	uint bump(uint i) { v += i; return v; }
	uint operator[](uint i) const { return v * 10u + i; }
};

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	X x = { 1u };
	uint m = 0u;
	const uint r = (m++, x)[x.bump(1u)];
	out[0] = r * 10u + m;
}
