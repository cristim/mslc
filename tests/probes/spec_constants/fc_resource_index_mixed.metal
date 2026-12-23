// EXPECT: valid
// MSL 5.8.1.4, issue #528: fixed and function constant indices of one kind, beside implicit ones of another.
// REFLECT: "kind": "Buffer", "metal_index": 0
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "kind": "Texture", "metal_index": 0
// REFLECT: "kind": "Texture", "metal_index": 1
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(device float4 *o [[buffer(0)]], device float4 *p [[buffer(c)]], texture2d<float> x,
              texture2d<float> y) { o[0] = p[0] + x.read(uint2(0)) + y.read(uint2(0)); }
