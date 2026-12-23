// EXPECT: valid
// The offsets and ids are MTLArgumentEncoder's. It reports length 208 and alignment 16; mslc reports the
// shader's sizeof and alignof, 224 and 32 (docs/argument-buffers.md).
// REFLECT: "encoded_length": 224, "alignment": 32
// REFLECT: { "name": "m[0].t", "kind": "Texture", "id": 1, "array_length": 1, "offset": 32, "size": 8,
// REFLECT: { "name": "m[0].in", "kind": "Data", "id": 2, "array_length": 1, "offset": 48, "size": 48, "type": "Inner" }
// REFLECT: { "name": "m[0].a", "kind": "Data", "id": 6, "array_length": 1, "offset": 96, "size": 4, "type": "float" }
// REFLECT: { "name": "m[1].t", "kind": "Texture", "id": 7, "array_length": 1, "offset": 128, "size": 8,
// REFLECT: { "name": "m[1].in", "kind": "Data", "id": 8, "array_length": 1, "offset": 144, "size": 48, "type": "Inner" }
// REFLECT: { "name": "m[1].a", "kind": "Data", "id": 12, "array_length": 1, "offset": 192, "size": 4, "type": "float" }
// DISASM-MATCH: OpDecorate %_arr__struct_[0-9A-Za-z_]+ ArrayStride 96[^0-9]
#include <metal_stdlib>
using namespace metal;
struct Inner { char c; float3 v; packed_float3 p; float f; };
struct Mid { texture2d<float> t; Inner in; alignas(32) float a; };
struct S { int h; Mid m[2]; };
static_assert(sizeof(S) == 224 && alignof(S) == 32, "layout");
kernel void k(constant S &s [[buffer(0)]], device float *o [[buffer(1)]]) {
    o[0] = float(s.h) + s.m[1].in.f + s.m[1].a + s.m[1].t.read(uint2(0)).x;
}
