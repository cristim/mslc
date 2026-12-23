// EXPECT: valid
// DISASM-CAPTURE: OpFunctionCall %void %[0-9]+ %([0-9]+) %float_2
// DISASM-MATCH-CAPTURED: OpAccessChain %_ptr_Function_uint %$1 %uint_0
// Refs cristim/mslc#548: a member template of a class template writes the instance, with T of the class and U of
// the member.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; template <typename U> void add(U x) { v += T(x); } };
kernel void k(device uint *o [[buffer(0)]])
{ B<uint> b = { 1 }; b.add(2.0f); o[0] = b.v; }
