// EXPECT: valid
// A member without [[id]] takes one more than the previous member's id (the specification, 2.13);
// an explicit id may leave a gap.
// REFLECT: { "name": "a", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8, "descriptor": { "set": 0, "binding": 0 },
// REFLECT: { "name": "b", "kind": "Texture", "id": 1, "array_length": 1, "offset": 8, "size": 8, "descriptor": { "set": 0, "binding": 1 },
// REFLECT: { "name": "c", "kind": "Sampler", "id": 7, "array_length": 1, "offset": 16, "size": 8, "descriptor": { "set": 0, "binding": 2 },
// REFLECT: { "name": "d", "kind": "Texture", "id": 8, "array_length": 1, "offset": 24, "size": 8, "descriptor": { "set": 0, "binding": 3 },
#include <metal_stdlib>
using namespace metal;
struct R {
    texture2d<float> a;
    texture2d<float> b;
    sampler c [[id(7)]];
    texture2d<float, access::write> d;
};
kernel void k(constant R& r [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    r.d.write(r.a.sample(r.c, float2(0.5)) + r.b.read(uint2(i, 0)), uint2(i, 0));
}
