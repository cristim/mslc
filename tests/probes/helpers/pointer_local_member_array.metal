// EXPECT: valid
// An array member reached through a pointer local: p->s[1].b is p's element, then the member, then index 1.
#include <metal_stdlib>
using namespace metal;
struct B { float b; };
struct T { float4 v; B s[3]; };
kernel void pointer_local_member_array(device T* t [[buffer(0)]], device float* out [[buffer(1)]],
                                       uint gid [[thread_position_in_grid]])
{
    device T* p = t + gid;
    p->s[1].b = 3.0f * p->v.x;
    out[gid] = p->s[1].b + p[0].s[2].b;
}
