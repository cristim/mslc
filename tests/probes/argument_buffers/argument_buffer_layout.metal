// EXPECT: valid
// The buffer's layout, as Apple's MTLArgumentEncoder lays it out (checked with newArgumentEncoderWithBufferIndex:
// on this struct: encodedLength 32, alignment 8, member offsets 0, 8, 16, 24): members packed in
// declaration order, 8 bytes per element, not at id * 8. The ids 5, 9 and 20 are sparse.
// REFLECT: "address_space": "constant", "encoded_length": 32, "alignment": 8
// REFLECT: { "name": "a", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
// REFLECT: { "name": "s", "kind": "Sampler", "id": 5, "array_length": 1, "offset": 8, "size": 8,
// REFLECT: { "name": "p", "kind": "Pointer", "id": 9, "array_length": 1, "offset": 16, "size": 8,
// REFLECT: { "name": "z", "kind": "Texture", "id": 20, "array_length": 1, "offset": 24, "size": 8,
#include <metal_stdlib>
using namespace metal;
struct R {
    texture2d<float> a [[id(0)]];
    sampler s [[id(5)]];
    device float* p [[id(9)]];
    texture2d<float> z [[id(20)]];
};
kernel void k(constant R& r [[buffer(2)]], device float* o [[buffer(0)]]) {
    o[0] = r.a.sample(r.s, float2(0)).x + r.p[0] + r.z.read(uint2(0)).x;
}
