// EXPECT: valid
// MSL 5.8.1.4, issue #528: an entry point template in a namespace takes a function constant, a derived constant
// and an ordinary constant as indices.
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": 0 }, "descriptor": { "set": 0, "binding": 0 }, "member": 0
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": -1 }, "descriptor": { "set": 0, "binding": 0 }, "member": 1
// REFLECT: "kind": "Buffer", "metal_index": 4
#include <metal_stdlib>
using namespace metal;
namespace n {
constant int a [[function_constant(0)]];
constant int b = a - 1;
constant int fixed = 4;
template<typename T> kernel void k(device T *p [[buffer(a)]], device T *q [[buffer(b)]], device T *o [[buffer(fixed)]]) {
    o[0] = p[0] + q[0];
}
}
template [[host_name("kf")]] kernel void n::k<float>(device float *p, device float *q, device float *o);
