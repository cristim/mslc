// EXPECT: valid
// MSL 5.8.1.2 and 5.8.1.4, issue #528: a gated parameter whose index is a function constant.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65537, "offset": 0 }
// REFLECT: { "name": "c", "type": "int", "index": 1, "spec_id": 65537
// REFLECT: { "name": "on", "type": "bool", "index": 0, "spec_id": 65536
#include <metal_stdlib>
using namespace metal;
constant bool on [[function_constant(0)]];
constant int c [[function_constant(1)]];
kernel void k(device int *in [[buffer(c), function_constant(on)]], device int *out [[buffer(1)]]) {
    if (on) { out[0] = in[0]; } else { out[0] = 0; }
}
