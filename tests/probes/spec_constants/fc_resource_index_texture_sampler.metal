// EXPECT: valid
// MSL 5.8.1.4, issue #528: texture and sampler indices from function constants. The bindings are the ones
// literal indices would get.
// REFLECT: "kind": "Texture", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 0, "binding": 1 }
// REFLECT: "kind": "TextureBuffer", "metal_index_constant": { "spec_id": 65536, "offset": 1 }, "descriptor": { "set": 0, "binding": 2 }
// REFLECT: "kind": "Sampler", "metal_index_constant": { "spec_id": 65537, "offset": 0 }, "descriptor": { "set": 0, "binding": 3 }
// REFLECT: "kind": "Buffer", "metal_index": 0
// DISASM-MATCH: OpDecorate %[0-9]+ Binding 3
#include <metal_stdlib>
using namespace metal;
constant int t [[function_constant(0)]];
constant int t1 = t + 1;
constant int s [[function_constant(1)]];
kernel void k(texture2d<float> tex [[texture(t)]], texture_buffer<float> tb [[texture(t1)]],
              sampler smp [[sampler(s)]], device float4 *o [[buffer(0)]]) {
    o[0] = tex.sample(smp, float2(0.5)) + tb.read(0u);
}
