// EXPECT: valid
// DISASM-MATCH: = OpLoad %_struct_[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %uint
// Refs cristim/mslc#550: [expr.call]. The object is named before the arguments, so j++ and j = 1 leave a[0]: out[0]
// is 10, out[1] is 11. out[2] is 221: a[0] is bumped to 2, read after that, and j ran once.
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
	uint j = 0u;
	out[0] = a[j].get(j++);
	j = 0u;
	out[1] = a[j].get(j = 1u);
	j = 0u;
	out[2] = a[j++].get(a[0].bump(1u)) * 10u + j;
}
