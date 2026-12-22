// EXPECT: valid
// Issues #528 and #527: an entry-point template with its stage in the attribute list sees the constant.
// REFLECT: "name": "kf"
// REFLECT: "metal_index_constant": { "spec_id": 65536, "offset": 2 }
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
constant int d = c + 2;
template <typename T> [[kernel]] void k(device T *x [[buffer(d)]]) { x[0] = T(1); }
template [[host_name("kf"), kernel]] void k<float>(device float *);
