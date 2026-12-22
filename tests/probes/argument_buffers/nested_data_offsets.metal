// EXPECT: valid
// Reads at byte offsets through two levels, computed by hand. Inner is plain data: c 0, v 16 (float3 takes 16),
// p 32 (packed, 12), f 44, size 48. Mid: t 0, in 16, a 64 (alignas 32), size 96. Top: h 0, m 32 and 128,
// ptr 224, length 256.
// REFLECT: "encoded_length": 256, "alignment": 32
// REFLECT: { "name": "h", "kind": "Data", "id": 0, "array_length": 1, "offset": 0, "size": 4, "type": "int" }
// REFLECT: { "name": "m[0].t", "kind": "Texture", "id": 1, "array_length": 1, "offset": 32, "size": 8,
// REFLECT: { "name": "m[0].in", "kind": "Data", "id": 2, "array_length": 1, "offset": 48, "size": 48, "type": "Inner" }
// REFLECT: { "name": "m[0].a", "kind": "Data", "id": 6, "array_length": 1, "offset": 96, "size": 4, "type": "float" }
// REFLECT: { "name": "m[1].t", "kind": "Texture", "id": 7, "array_length": 1, "offset": 128, "size": 8,
// REFLECT: { "name": "m[1].in", "kind": "Data", "id": 8, "array_length": 1, "offset": 144, "size": 48, "type": "Inner" }
// REFLECT: { "name": "m[1].a", "kind": "Data", "id": 12, "array_length": 1, "offset": 192, "size": 4, "type": "float" }
// REFLECT: { "name": "ptr", "kind": "Pointer", "id": 13, "array_length": 1, "offset": 224, "size": 8,
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 32[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 3 Offset 44[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 64[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 224[^0-9]
// DISASM-MATCH: OpDecorate %_arr__struct_[0-9A-Za-z_]+ ArrayStride 96[^0-9]
#include <metal_stdlib>
using namespace metal;
struct Inner { char c; float3 v; packed_float3 p; float f; };
struct Mid { texture2d<float> t; Inner in; alignas(32) float a; };
struct Top { int h; Mid m[2]; device float *ptr; };
kernel void k(constant Top &r [[buffer(0)]], device float *o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[0] = float(r.h) + r.m[1].in.v.y + r.m[1].in.p.z + r.m[i].in.f + r.m[i].a + r.ptr[1]
        + r.m[1].t.read(uint2(0)).x;
    float size[sizeof(Top) == 256 && sizeof(Mid) == 96 ? 1 : -1];
    size[0] = 0.0;
    o[1] = size[0];
}
