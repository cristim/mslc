// EXPECT: valid
// C++17 [dcl.fct]/5: "float v[]" is "float *v", so its address space and const make overloads, and it differs from
// a value of the element type.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "constant_suffix"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "device_suffix"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "const_suffix"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "value"
#include <metal_stdlib>
using namespace metal;
[[host_name("constant_suffix")]] kernel void k(constant uint v[] [[buffer(1)]]) {}
[[host_name("device_suffix")]] kernel void k(device uint v[] [[buffer(1)]]) {}
[[host_name("const_suffix")]] kernel void k(const device uint v[] [[buffer(1)]]) {}
[[host_name("value")]] kernel void k(uint v [[thread_position_in_grid]]) {}
