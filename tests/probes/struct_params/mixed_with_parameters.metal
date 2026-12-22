// EXPECT: valid
// MSL specification 5.2.1: members and parameters number as one list.
// REFLECT: "metal_index": 1, "descriptor": { "set": 0, "binding": 0 }, "member": 1, "param_index": 1, "name": "all.p"
// REFLECT: "name": "all.c"
// REFLECT: "name": "all.t"
#include <metal_stdlib>
using namespace metal;
struct All { device float* p; constant float* c [[buffer(3)]]; texture2d<float> t; };
kernel void k(device float* a, All all, texture2d<float> u, device float* z, device float* o [[buffer(4)]], uint g [[thread_position_in_grid]])
{ o[g] = a[g] + all.p[g] + all.c[g] + z[g] + all.t.read(uint2(g)).x + u.read(uint2(g)).x; }
