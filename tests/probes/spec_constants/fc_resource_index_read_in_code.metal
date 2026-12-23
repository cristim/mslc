// EXPECT: valid
// MSL 5.8.1.4, issue #528: a constant that is both an index and read in code is listed once, with the SpecId
// the module decorates.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 2 }
// REFLECT-COUNT: 1 { "name": "a", "type": "int", "index": 0, "spec_id": 65536
// DISASM-CAPTURE: OpDecorate (%[0-9]+) SpecId 65536
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = a + 2;
kernel void k(device int *p [[buffer(a)]], device int *q [[buffer(b)]]) { p[0] = a; q[0] = b; }
