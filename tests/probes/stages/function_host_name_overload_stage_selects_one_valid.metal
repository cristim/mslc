// EXPECT: valid
// --stage selects one of two overloads, and the reflection has that one's name, binding and function constant.
// FLAG: --stage
// FLAG: kernel
// REFLECT: "name": "f_compute"
// REFLECT: "name": "d_compute"
// REFLECT: "name": "in_compute", "type"
// REFLECT-NOT: "name": "f_vertex"
// REFLECT-NOT: "name": "d_vertex"
// REFLECT-NOT: "name": "in_vertex"
#include <metal_stdlib>
using namespace metal;
constant int in_compute [[function_constant(0)]];
constant float in_vertex [[function_constant(1)]];
[[host_name("f_compute")]] kernel void f(device int* d_compute [[buffer(1)]]) { d_compute[0] = in_compute; }
[[host_name("f_vertex")]] vertex float4 f(const device float4* d_vertex [[buffer(2)]], uint i [[vertex_id]]) {
	return d_vertex[i] * in_vertex;
}
