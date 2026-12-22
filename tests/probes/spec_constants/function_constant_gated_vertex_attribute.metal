// EXPECT: valid
// MSL 5.8.1.3, issue #528: gated fields of a vertex [[stage_in]] struct keep their Input variables, and each
// VertexInput entry names its gate. The constants behind the gates are listed though nothing reads them.
// REFLECT: "kind": "VertexInput", "metal_index": 0, "location": 0, "name": "p" }
// REFLECT: "metal_index": 1, "location": 1, "function_constant": "g", "type": "float4", "name": "q" }
// REFLECT: "metal_index": 2, "location": 2, "function_constant": "both", "type": "float4", "name": "r" }
// REFLECT: { "name": "g", "type": "bool", "index": 0, "spec_id": 65536
// REFLECT: { "name": "n", "type": "int", "index": 1, "spec_id": 65537
// DISASM-MATCH: OpDecorate %[0-9]+ Location 1
// DISASM-MATCH: OpDecorate %[0-9]+ Location 2
// DISASM-NOT: SpecId 65536
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
constant int n [[function_constant(1)]];
constant bool both = g && n > 0;
struct V {
    float4 p [[attribute(0)]];
    float4 q [[attribute(1), function_constant(g)]];
    float4 r [[attribute(2), function_constant(both)]];
};
vertex float4 v(V i [[stage_in]]) { return i.p; }
