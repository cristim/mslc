// EXPECT valid
// packed_bfloat3 has alignment 2, so no access through p or r may say Aligned 4 or 8.
#include <metal_stdlib>
using namespace metal;
kernel void k(constant packed_bfloat3& p [[buffer(0)]], device packed_bfloat3& r [[buffer(1)]]) {
    bfloat3 v = p;
    r = v + p;
    r.y = p[0];
    r.xz = v.zy;
}
