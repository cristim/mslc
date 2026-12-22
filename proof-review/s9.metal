// EXPECT: valid: buffer indices a=0 all.p=1 all.c=3 z=2 o=4; textures all.t=0 u=1
#include <metal_stdlib>
using namespace metal;
struct All { device float* p; constant float* c [[buffer(3)]]; texture2d<float> t; };
kernel void k(device float* a, All all, texture2d<float> u, device float* z, device float* o [[buffer(4)]], uint g [[thread_position_in_grid]])
{ o[g] = a[g] + all.p[g] + all.c[g] + z[g] + all.t.read(uint2(g)).x + u.read(uint2(g)).x; }
