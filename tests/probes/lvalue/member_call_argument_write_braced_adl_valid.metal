// EXPECT: valid
// DISASM-MATCH: = OpLoad %_struct_[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %uint
// Refs cristim/mslc#550: the write is seen however the argument makes it: inside a braced list (out[0] is 22), or
// in a function found by argument-dependent lookup (out[1] is 22).
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	void add(uint x) { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};
namespace N { struct D { uint v; uint get(uint x) const { return v * 10u + x; } };
	uint bumpD(thread D &d, uint x) { d.v += x; return d.v; } }

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C c = { 1u };
	C a[2] = { { 1u }, { 5u } };
	out[0] = c.get(C{ c.bump(1u) }.v - 0u);
	N::D d = { 1u };
	out[1] = d.get(bumpD(d, 1u));
}
