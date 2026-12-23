// EXPECT: valid
// With textures and samplers only there is no memory to read, so no Buffer entry and no requirement.
// REFLECT: "address_space": "constant", "encoded_length": 8, "alignment": 8, "members"
// REFLECT-NOT: "requires"
// REFLECT-NOT: "kind": "Buffer", "metal_index": 0
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
kernel void k(constant R* r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r->a.read(uint2(0)); }
