// EXPECT: valid
// MSL 4.1 section 5.1.10: [[host_name]] on a vertex and on a fragment function.
// DISASM-MATCH: OpEntryPoint Vertex %[0-9]+ "host_vertex"
// DISASM-MATCH: OpEntryPoint Fragment %[0-9]+ "host_fragment"
// REFLECT: "name": "host_vertex"
// REFLECT: "name": "host_fragment"
#include <metal_stdlib>
using namespace metal;
[[host_name("host_vertex")]] vertex float4 source_vertex(uint i [[vertex_id]]) { return float4(float(i), 0.0f, 0.0f, 1.0f); }
[[fragment, host_name("host_fragment")]] float4 source_fragment() { return float4(1.0f); }
