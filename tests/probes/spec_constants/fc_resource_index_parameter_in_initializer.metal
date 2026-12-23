// EXPECT: valid
// MSL 5.8.1.4, issue #528: a parameter named like the function constant hides nothing inside an initialiser.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 1 }
#include <metal_stdlib>
using namespace metal;
constant int input [[function_constant(0)]];
constant int slot = input + 1;
kernel void k(texture2d<int> input [[texture(0)]], device int *o [[buffer(slot)]]) { o[0] = input.read(uint2(0)).x; }
