// EXPECT: valid
// DISASM-MATCH: = OpLoad %_struct_[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %uint
// Refs cristim/mslc#550: a[j++] names one element, evaluated once, before the argument: out[0] is 161 (a[0] is 1,
// the argument is 6, j is 1). A member call in the argument used to drop the object, and j++ ran again.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	template <typename T> uint gett(T x) const { return v * 10u + uint(x); }
};

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C a[2] = { { 1u }, { 5u } };
	uint j = 0u;
	out[g] = a[j++].gett(a[1].bump(1u)) * 10u + j;
}
