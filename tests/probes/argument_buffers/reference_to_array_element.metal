// EXPECT: valid
// An element of an array of structs, with a literal index, as an argument and as a local: it is at 32 + 16 = 48,
// with its float4 at 16 inside it, and an array of textures in it takes a run-time index.
// REFLECT: { "name": "m[1].t", "kind": "Texture", "id": 3, "array_length": 2, "offset": 32, "size": 16,
// REFLECT: { "name": "m[1].v", "kind": "Data", "id": 5, "array_length": 1, "offset": 48, "size": 16, "type": "float4" }
// DISASM: NonUniform
#include <metal_stdlib>
using namespace metal;
struct M { array<texture2d<float>, 2> t; float4 v; };
struct R { M m[2]; };
float4 fetch(constant M &m, uint i) { return m.t[i].read(uint2(0)) + m.v; }
kernel void k(constant R &r [[buffer(0)]], device float4 *o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    constant M &second = r.m[1];
    o[0] = fetch(r.m[1], i) + second.v + second.t[0].read(uint2(0));
}
