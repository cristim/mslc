// EXPECT: valid
// DISASM-MATCH: = OpPhi %_struct_[0-9]+ [^=]+= OpFunctionCall %uint
// Refs cristim/mslc#550: the condition picks the object before the argument runs, and the object is read after it:
// out[0] is 22 and out[1] is 53: m++ does not move the
// choice made from m before it.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	void add(uint x) { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C c = { 1u };
	C a[2] = { { 1u }, { 5u } };
	out[0] = (g < 64u ? a[0] : a[1]).get(a[0].bump(1u));
	uint m = 3u;
	out[1] = (m == 3u ? a[1] : a[0]).get(m++);
}
