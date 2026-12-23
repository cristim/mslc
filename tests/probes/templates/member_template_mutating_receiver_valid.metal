// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %([0-9]+) %float_2
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ %$1 %[0-9]+
// DISASM-MATCH-CAPTURED: OpAccessChain %_ptr_Function_uint %$1 %uint_0
// DISASM: OpConvertFToU %uint %float_3_5
// Refs cristim/mslc#548: [temp.mem]. A member template that is not const writes the caller's object, with a deduced
// and with an explicit argument: both calls pass the variable's own pointer, and c.v is read back from it.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; template <typename T> void add(T x) thread { v += uint(x); } };
kernel void k(device uint *o [[buffer(0)]])
{ C c = { 1 }; c.add(2.0f); c.add<uint>(3.5f); o[0] = c.v; }
