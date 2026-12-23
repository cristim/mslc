// EXPECT: valid
// An array of arrays is one member: its length is the product, its stride the innermost element's, and each
// element takes the ids of its own members.
// REFLECT: "encoded_length": 104, "alignment": 8
// REFLECT: { "name": "g", "kind": "Data", "id": 1, "array_length": 6, "offset": 8, "size": 24, "type": "float", "array_stride": 4 }
// REFLECT: { "name": "n", "kind": "Data", "id": 7, "array_length": 4, "offset": 32, "size": 64, "type": "N", "array_stride": 16 }
// REFLECT: { "name": "z", "kind": "Data", "id": 19, "array_length": 1, "offset": 96, "size": 4, "type": "int" }
#include <metal_stdlib>
using namespace metal;
struct N { float a[2]; int2 b; };
struct R { texture2d<float> t; float g[2][3]; N n[2][2]; int z; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[i] = r.g[1][i] + float(r.n[i][1].b.x) + float(r.z) + r.t.read(uint2(i)).x;
}
