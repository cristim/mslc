// EXPECT: valid
// MSL 5.8.1.4, issue #528: constants of one name in different namespaces, and a gate named by its resolved name.
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 0
// REFLECT: "metal_index_constant": { "spec_id": 65537, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 1
// REFLECT: "metal_index_constant": { "spec_id": 65538, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 2
// REFLECT: "param_index": 2, "function_constant": "y::on", "name": "r"
// REFLECT: { "name": "c", "type": "int", "index": 0, "spec_id": 65536
// REFLECT: { "name": "x::c", "type": "int", "index": 1, "spec_id": 65537
// REFLECT: { "name": "y::c", "type": "int", "index": 2, "spec_id": 65538
// REFLECT: { "name": "y::on", "type": "bool", "index": 3, "spec_id": 65539
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
namespace x { constant int c [[function_constant(1)]]; }
namespace y { constant int c [[function_constant(2)]]; constant bool on [[function_constant(3)]]; }
using y::on;
kernel void k(device int *p [[buffer(c)]], device int *q [[buffer(x::c)]],
              device int *r [[buffer(y::c), function_constant(on)]]) { p[0] = q[0]; }
