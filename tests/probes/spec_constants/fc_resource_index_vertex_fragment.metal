// EXPECT: valid
// MSL 5.8.1.4, issue #528: vertex and fragment indices; the descriptor sets are the stages' own.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 1, "binding": 0 }
// REFLECT: "kind": "Texture", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 1, "binding": 1 }
// REFLECT: "kind": "Sampler", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 1, "binding": 2 }
// REFLECT-COUNT: 2 { "name": "c", "type": "int", "index": 0, "spec_id": 65536
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
vertex float4 v(constant float4 *p [[buffer(c)]], uint i [[vertex_id]]) { return p[i]; }
fragment float4 f(constant float4 &p [[buffer(c)]], texture2d<float> t [[texture(c)]], sampler s [[sampler(c)]]) {
    return p + t.sample(s, float2(0));
}
