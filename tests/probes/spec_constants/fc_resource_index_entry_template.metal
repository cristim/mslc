// EXPECT: valid
// MSL 5.8.1.4, issue #528: both instantiations of an entry point template take the index.
// REFLECT-COUNT: 2 "metal_index_constant": { "spec_id": 65536, "offset": 1 }
// REFLECT: "name": "kf"
// REFLECT: "name": "ki"
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = a + 1;
template<typename T> kernel void k(device T *o [[buffer(b)]]) { o[0] = T(1); }
template [[host_name("kf")]] kernel void k<float>(device float *o [[buffer(b)]]);
template [[host_name("ki")]] kernel void k<int>(device int *o [[buffer(b)]]);
