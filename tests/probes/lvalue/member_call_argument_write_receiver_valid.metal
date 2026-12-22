// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %([0-9]+) %[0-9]+
// DISASM-MATCH-CAPTURED: OpStore %$1 %[0-9]+[^%]+%[0-9]+ = OpFunctionCall %void %[0-9]+ %$1 %[0-9]+
// Refs cristim/mslc#550: [expr.call]. add takes a[0] itself, so it sees what bump wrote: 4. The copy passed for the
// element is filled right before the call, after the argument has run.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	uint bump(uint x) thread { v += x; return v; }
	void add(uint x) thread { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};
kernel void k(device uint *o [[buffer(0)]])
{ C a[2] = { { 1 }, { 5 } }; a[0].add(a[0].bump(1)); o[0] = a[0].v; }
