// EXPECT: valid
// MSL 5.8.1.4, issue #528: helper functions receive resources whose indices are function constants.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "kind": "Texture", "metal_index_constant": { "spec_id": 65536, "offset": 1 }
// REFLECT: "kind": "Sampler", "metal_index_constant": { "spec_id": 65536, "offset": 2 }
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
constant int base [[function_constant(0)]];
constant int second = base + 1;
constant int third = second + 1;
float4 fetch(texture2d<float> t, sampler s) { return t.sample(s, float2(0.5), level(0)); }
void put(device float4 *p, float4 v) { p[0] = v; }
kernel void k(device float4 *o [[buffer(base)]], texture2d<float> t [[texture(second)]],
              sampler s [[sampler(third)]]) { put(o, fetch(t, s)); }
