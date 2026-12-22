// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %([0-9]+) %[0-9]+
// DISASM-MATCH-CAPTURED: OpStore %$1 %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %void %[0-9]+ %$1 %[0-9]+
// Refs cristim/mslc#550: the order of the two arguments is open, but a reference reads nothing before the call: 4.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	uint bump(uint x) thread { v += x; return v; }
	void add(uint x) thread { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};
void h(thread C &c, uint x) { c.v += x; }
kernel void k(device uint *o [[buffer(0)]])
{ C a[2] = { { 1 }, { 5 } }; h(a[0], a[0].bump(1)); o[0] = a[0].v; }
