// EXPECT: valid
// C++: the volatile of a pointee is part of the parameter type, so these are overloads.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k_plain"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k_volatile"
#include <metal_stdlib>
using namespace metal;
[[host_name("k_plain")]] kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
[[host_name("k_volatile")]] kernel void k(volatile device uint* o [[buffer(0)]]) { o[0] = 2; }
