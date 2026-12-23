// EXPECT: valid
// MSL 5.8.1.3, issue #528: a gate through is_function_constant_defined lists the constant it asks about.
// REFLECT: "location": 1, "function_constant": "d", "type": "int4", "name": "q" }
// REFLECT: { "name": "g", "type": "bool", "index": 0, "spec_id": 65536, "defined_spec_id": 131072 }
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
constant bool d = is_function_constant_defined(g);
struct V { float4 p [[attribute(0)]]; int4 q [[attribute(1), function_constant(d)]]; };
vertex float4 v(V i [[stage_in]]) { return i.p; }
