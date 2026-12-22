// EXPECT valid: b offset 0 size 1; b3 offset 4 size 4 type bool3; s offset 8; pk offset 16 size 6 type packed_short3; c offset 22 size 1; m offset 24 size 16 type half2x4 alignment 8; q offset 48 size 16; encoded_length 64 alignment 16; ids 0..6
#include <metal_stdlib>
using namespace metal;
struct R { bool b; bool3 b3; sampler s; packed_short3 pk; char c; half2x4 m; float4 q; };
static_assert(sizeof(R) == 64 && alignof(R) == 16, "layout");
kernel void k(device R& r [[buffer(0)]], texture2d<float> t [[texture(0)]]) {
    r.b3 = !r.b3; r.b = r.b3.y; r.pk.y = 3; r.c += 1; r.m[1].z = 2.0h; r.q.xw = t.sample(r.s, r.q.xy, level(0)).yz;
}
