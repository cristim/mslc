// EXPECT: valid
// MSL 4.1 section 5.1.10, measured with Apple's compiler (Metal 4.0): overloads with host names of their own are
// listed under those names. Each entry point has its own bindings, and the builtins tell which body it has.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k_uint"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k_float"
// DISASM-NO-MATCH: OpEntryPoint GLCompute %[0-9]+ "k"
// DISASM-ENTRY-BUILTINS: k_uint GlobalInvocationId
// DISASM-ENTRY-BUILTINS: k_float LocalInvocationIndex
// The body under each name indexes buffers of its own element type.
// DISASM-CAPTURE: OpEntryPoint GLCompute %([0-9]+) "k_uint"
// DISASM-CAPTURE: OpEntryPoint GLCompute %([0-9]+) "k_float"
// DISASM-MATCH-CAPTURED: %$1 = OpFunction[^F]*_ptr_PhysicalStorageBuffer_uint 
// DISASM-MATCH-CAPTURED: %$2 = OpFunction[^F]*_ptr_PhysicalStorageBuffer_float 
// REFLECT: "name": "k_uint"
// REFLECT: "name": "k_float"
// REFLECT-NOT: "name": "k",
// REFLECT-COUNT: 1 "metal_index": 0, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "o_uint"
// REFLECT-COUNT: 1 "metal_index": 3, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "o_float"
// REFLECT-COUNT: 1 "metal_index": 5, "descriptor": { "set": 0, "binding": 0 }, "member": 1, "param_index": 1, "name": "i_float"
#include <metal_stdlib>
using namespace metal;
[[host_name("k_uint")]] kernel void k(device uint* o_uint [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	o_uint[i] = 1;
}
[[host_name("k_float")]] kernel void k(device float* o_float [[buffer(3)]], device const float* i_float [[buffer(5)]],
	uint i [[thread_index_in_threadgroup]]) {
	o_float[i] = i_float[i];
}
