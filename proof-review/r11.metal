// EXPECT valid: pointer members; p access Read, q and w ReadWrite; offsets p 8, q 16, w 24, n 32; encoded_length 40; i is incremented once; atomic on q
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node* next; };
struct R { texture2d<float> t; const device float* p; device atomic_uint* q; device float4* w; device Node* n; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) {
    int i = 0;
    r.w[i++].y += r.p[1];
    atomic_fetch_add_explicit(r.q, 1u, memory_order_relaxed);
    r.n->next->v = 2.0;
    o[0] = float(i) + r.t.read(uint2(0)).x;
}
