// EXPECT: valid
// An array takes an id per element and a struct one per member (2.13); a matrix and a vector take one.
// REFLECT: "encoded_length": 224, "alignment": 16
// REFLECT: { "name": "w", "kind": "Data", "id": 1, "array_length": 3, "offset": 8, "size": 12, "type": "float", "array_stride": 4 }
// REFLECT: { "name": "c", "kind": "Data", "id": 20, "array_length": 4, "offset": 20, "size": 16, "type": "int", "array_stride": 4 }
// REFLECT: { "name": "v", "kind": "Data", "id": 24, "array_length": 2, "offset": 48, "size": 32, "type": "float3", "array_stride": 16 }
// REFLECT: { "name": "pk", "kind": "Data", "id": 26, "array_length": 1, "offset": 80, "size": 12, "type": "packed_float3" }
// REFLECT: { "name": "h", "kind": "Data", "id": 27, "array_length": 1, "offset": 92, "size": 2, "type": "half" }
// REFLECT: { "name": "b", "kind": "Data", "id": 28, "array_length": 1, "offset": 94, "size": 1, "type": "bool" }
// REFLECT: { "name": "lights", "kind": "Data", "id": 29, "array_length": 2, "offset": 96, "size": 64, "type": "Light", "array_stride": 32 }
// REFLECT: { "name": "m", "kind": "Data", "id": 33, "array_length": 1, "offset": 160, "size": 48, "type": "float3x3" }
// REFLECT: { "name": "last", "kind": "Texture", "id": 34, "array_length": 1, "offset": 208, "size": 8,
#include <metal_stdlib>
using namespace metal;
struct Light { float3 position; float power; };
struct R {
    texture2d<float> a;
    float w[3];
    int c[4] [[id(20)]];
    array<float3, 2> v;
    packed_float3 pk;
    half h;
    bool b;
    Light lights[2];
    float3x3 m;
    texture2d<float> last;
};
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[0] = r.w[i] + float(r.c[i]) + r.v[1].z + r.pk.y + float(r.h) + float(r.b) + r.lights[i].power
        + r.m[2].x + r.a.read(uint2(0)).x + r.last.read(uint2(0)).x;
}
