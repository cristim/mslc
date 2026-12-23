// EXPECT: valid
// MSL 5.8.1.4, issue #528: two steps, a literal on the left, a negative offset and an unsigned constant.
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": 5 }, "descriptor": { "set": 0, "binding": 0 }, "member": 0
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": -3 }, "descriptor": { "set": 0, "binding": 0 }, "member": 1
// REFLECT: "metal_index_constant": { "spec_id": 65537, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 2
// REFLECT: "metal_index_constant": { "spec_id": 65537, "offset": 1 }, "descriptor": { "set": 0, "binding": 0 }, "member": 3
// REFLECT: { "name": "u", "type": "uint", "index": 1, "spec_id": 65537
#include <metal_stdlib>
using namespace metal;
constant ushort a [[function_constant(0)]];
constant uint u [[function_constant(1)]];
constant int b = a + 2;
constant int c = 3 + b;
constant int d = a - 3;
constant uint e = u + 1u;
kernel void k(device int *p [[buffer(c)]], device int *q [[buffer(d)]], device int *r [[buffer(u)]],
              device int *s [[buffer(e)]]) { p[0] = q[0] + r[0] + s[0]; }
