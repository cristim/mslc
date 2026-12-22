// EXPECT: valid
// MSL 4.1 section 5.1.10: overloads in a namespace, beside another of the same last name outside it. Without a
// host_name the source name is the final name, so one overload of a set may have none. A function constant and the
// builtins stay with the overload that reads them.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "ns::k"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "ns_int"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "outer_int"
// The colons of ns::k keep a built-ins needle from naming it, so its body is found by its id.
// DISASM-CAPTURE: OpEntryPoint GLCompute %([0-9]+) "ns::k"
// DISASM-CAPTURE: OpEntryPoint GLCompute %([0-9]+) "ns_int"
// DISASM-CAPTURE: OpDecorate %([0-9]+) SpecId 65536
// DISASM-MATCH-CAPTURED: %$1 = OpFunction[^F]*%gl_GlobalInvocationID[^F]*_ptr_PhysicalStorageBuffer_uint 
// The function constant is read by the body named ns_int.
// DISASM-MATCH-CAPTURED: %$2 = OpFunction[^F]*OpStore %[0-9]+ %$3 
// DISASM-ENTRY-BUILTINS: ns_int SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: k LocalInvocationId
// DISASM-ENTRY-BUILTINS: outer_int WorkgroupId
// REFLECT-COUNT: 1 "name": "ns::k"
// REFLECT-COUNT: 1 "name": "ns_int"
// REFLECT-COUNT: 1 "name": "k",
// REFLECT-COUNT: 1 "name": "outer_int"
// REFLECT-COUNT: 1 "function_constants"
#include <metal_stdlib>
using namespace metal;
constant int scale [[function_constant(0)]];
namespace ns {
kernel void k(device uint* o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[i] = 1; }
[[host_name("ns_int")]] kernel void k(device int* o [[buffer(1)]], uint i [[thread_index_in_simdgroup]]) {
	o[i] = scale;
}
}
kernel void k(device float* o [[buffer(2)]], uint i [[thread_position_in_threadgroup]]) { o[i] = 1.0f; }
[[host_name("outer_int")]] kernel void k(device int* o [[buffer(3)]], uint i [[threadgroup_position_in_grid]]) {
	o[i] = 2;
}
