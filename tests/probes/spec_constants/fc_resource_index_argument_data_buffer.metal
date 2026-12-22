// EXPECT: valid
// Issues #528 and #525: an argument buffer with plain data is a Buffer entry too, at the same index and gate.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "function_constant": "on"
// REFLECT: "kind": "ArgumentBuffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "requires": [ "buffer_memory" ]
// REFLECT-COUNT: 2 "function_constant": "on"
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
constant bool on [[function_constant(1)]];
struct R { texture2d<float> a; float4 k; };
kernel void k(constant R &r [[buffer(c), function_constant(on)]], device float4 *o [[buffer(0)]]) {
  if (on) o[0] = r.a.read(uint2(0)) * r.k;
}
