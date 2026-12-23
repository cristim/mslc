// EXPECT: valid
// MSL 4.1 section 5.1.10: overloads may be of different stages.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "f_compute"
// DISASM-MATCH: OpEntryPoint Vertex %[0-9]+ "f_vertex"
// DISASM-MATCH: OpEntryPoint Fragment %[0-9]+ "f_fragment"
// DISASM-ENTRY-BUILTINS: f_compute GlobalInvocationId
// DISASM-ENTRY-BUILTINS: f_vertex VertexIndex, Position
// DISASM-ENTRY-BUILTINS: f_fragment FragCoord
// REFLECT-COUNT: 1 "metal_index": 1, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "d_compute"
// REFLECT-COUNT: 1 "name": "d_vertex"
// REFLECT-COUNT: 1 "name": "d_fragment"
#include <metal_stdlib>
using namespace metal;
[[host_name("f_compute")]] kernel void f(device int* d_compute [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	d_compute[i] = 1;
}
[[host_name("f_vertex")]] vertex float4 f(const device float4* d_vertex [[buffer(2)]], uint i [[vertex_id]]) {
	return d_vertex[i];
}
[[host_name("f_fragment")]] fragment float4 f(float4 p [[position]], constant float4& d_fragment [[buffer(4)]]) {
	return d_fragment + p;
}
