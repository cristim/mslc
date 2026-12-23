// EXPECT: valid
// The C layout with 8 bytes for a texture or sampler, and the shader's sizeof and alignof agree with it.
// REFLECT: "name": "a", "address_space": "constant", "encoded_length": 16, "alignment": 8,
// REFLECT: { "name": "h", "kind": "Data", "id": 1, "array_length": 1, "offset": 8, "size": 4, "type": "int" }
// REFLECT: "name": "b", "address_space": "constant", "encoded_length": 16, "alignment": 8,
// REFLECT: { "name": "h", "kind": "Data", "id": 0, "array_length": 1, "offset": 0, "size": 4, "type": "int" }
// REFLECT: { "name": "t", "kind": "Texture", "id": 1, "array_length": 1, "offset": 8, "size": 8,
// REFLECT: "name": "c", "address_space": "constant", "encoded_length": 32, "alignment": 16,
// REFLECT: { "name": "v", "kind": "Data", "id": 0, "array_length": 1, "offset": 0, "size": 16, "type": "float3" }
// REFLECT: { "name": "f", "kind": "Data", "id": 1, "array_length": 1, "offset": 16, "size": 4, "type": "float" }
// REFLECT: { "name": "s", "kind": "Sampler", "id": 2, "array_length": 1, "offset": 24, "size": 8,
// REFLECT: "name": "d", "address_space": "constant", "encoded_length": 80, "alignment": 16,
// REFLECT: { "name": "m", "kind": "Data", "id": 0, "array_length": 1, "offset": 0, "size": 64, "type": "float4x4" }
// REFLECT: { "name": "p", "kind": "Pointer", "id": 1, "array_length": 1, "offset": 64, "size": 8,
#include <metal_stdlib>
using namespace metal;
struct A { texture2d<float> t; int h; };
struct B { int h; texture2d<float> t; };
struct C { float3 v; float f; sampler s; };
struct D { float4x4 m; device float* p [[id(1)]]; };
kernel void k(constant A& a [[buffer(0)]], constant B& b [[buffer(1)]], constant C& c [[buffer(2)]],
    constant D& d [[buffer(3)]], device float* o [[buffer(4)]])
{
    o[0] = a.t.read(uint2(a.h)).x + b.t.read(uint2(b.h)).x + a.t.sample(c.s, c.v.xy).x + c.f + d.m[1].y + d.p[0];
    // A wrong size or alignment is a negative array length, which does not compile.
    float sizes[sizeof(A) == 16 && sizeof(B) == 16 && sizeof(C) == 32 && sizeof(D) == 80 ? 1 : -1];
    float alignments[alignof(A) == 8 && alignof(B) == 8 && alignof(C) == 16 && alignof(D) == 16 ? 1 : -1];
    sizes[0] = 1.0;
    alignments[0] = 1.0;
    o[1] = sizes[0] + alignments[0];
}
