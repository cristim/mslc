// EXPECT: valid
// A member's alignas moves it and raises the reported alignment, to which the length is rounded up.
// REFLECT: "encoded_length": 64, "alignment": 32
// REFLECT: { "name": "k", "kind": "Data", "id": 1, "array_length": 1, "offset": 32, "size": 4, "type": "float" }
// REFLECT: { "name": "t", "kind": "Texture", "id": 2, "array_length": 1, "offset": 40, "size": 8,
// REFLECT: { "name": "e", "kind": "Data", "id": 3, "array_length": 1, "offset": 48, "size": 4, "type": "float" }
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; alignas(32) float k; texture2d<float> t; alignas(16) float e; };
static_assert(sizeof(R) == 64 && alignof(R) == 32, "layout");
kernel void k(constant R* r [[buffer(0)]], device float* o [[buffer(1)]]) {
    o[0] = r->k + (*r).e + r[0].a.read(uint2(0)).x + r->t.read(uint2(0)).x;
}
