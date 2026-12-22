// EXPECT: valid
// DISASM-CAPTURE: %([0-9]+) = OpVariable %_ptr_Function__struct_[0-9]+ Function
// DISASM-MATCH-CAPTURED: OpFunctionCall %uint %[0-9]+ %$1 %float_2
// DISASM: OpConstant %uint 10
// DISASM-NOT: OpConstant %uint 99
// Refs cristim/mslc#548: C++ picks the member template that is not const on an object that is not const, so the
// const one is never instantiated and the object is passed as its own pointer.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	template <typename T> uint pick(T x) const { return 99u; }
	template <typename T> uint pick(T x) { v += 10u; return v; }
};
kernel void k(device uint *o [[buffer(0)]])
{ C c = { 1 }; o[0] = c.pick(2.0f); o[1] = c.v; }
