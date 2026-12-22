// EXPECT: valid
// DISASM-CAPTURE: %([0-9]+) = OpLoad %_struct_[0-9]+ 
// DISASM-MATCH-CAPTURED: = OpFunctionCall %uint %[0-9]+ %$1 %[0-9]+
// DISASM-MATCH: = OpFunctionCall %uint %[0-9]+ %[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpLoad %_struct_[0-9]+ 
// Refs cristim/mslc#550: a const reference parameter names the object, so it reads what a later argument wrote: 22.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	uint bump(uint x) thread { v += x; return v; }
	void add(uint x) thread { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};
uint g(thread const C &c, uint x) { return c.v * 10u + x; }
kernel void k(device uint *o [[buffer(0)]])
{ C c = { 1 }; o[0] = g(c, c.bump(1)); }
