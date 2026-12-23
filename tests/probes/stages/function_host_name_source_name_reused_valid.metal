// EXPECT: valid
// MSL 4.1 section 5.1.10: the source name of a renamed function is not a name a host sees, so an instantiation
// may take it.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "x"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "a"
// REFLECT: "name": "x"
// REFLECT: "name": "a"
#include <metal_stdlib>
using namespace metal;
[[host_name("x")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
template <typename T> kernel void t(device T* d [[buffer(0)]]) { d[0] = T(2); }
template [[host_name("a")]] kernel void t(device int*);
