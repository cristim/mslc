// EXPECT: valid
// MSL 2.5: a packed_bfloat3 has the alignment of a bfloat, 2, through a reference as through a pointer.
// DISASM-MATCH: Aligned 2
// DISASM-NOT: Aligned 4
// DISASM-NOT: Aligned 8
#include <metal_stdlib>
using namespace metal;
kernel void k(constant packed_bfloat3& p [[buffer(0)]], device packed_bfloat3& r [[buffer(1)]]) {
    bfloat3 v = p;
    r = v + p;
    r.y = p[0];
    r.xz = v.zy;
}
