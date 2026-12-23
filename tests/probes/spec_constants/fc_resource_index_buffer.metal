// EXPECT: valid
// MSL 5.8.1.4, issue #528: a function constant and a constant computed from it as buffer indices. The module
// does not depend on them; the reflection gives each as the constant's SpecId plus an offset.
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 0
// REFLECT: "kind": "Buffer", "metal_index_constant": { "spec_id": 65536, "offset": 2 }, "descriptor": { "set": 0, "binding": 0 }, "member": 1
// REFLECT: { "name": "indexA", "type": "int", "index": 0, "spec_id": 65536
// REFLECT-NOT: "metal_index":
// DISASM-NOT: SpecId 65536
#include <metal_stdlib>
using namespace metal;
constant int indexA [[function_constant(0)]];
constant int indexB = indexA + 2;
kernel void k(constant int &n [[buffer(indexA)]], device int *o [[buffer(indexB)]]) { o[0] = n; }
