// EXPECT valid
// Threadgroup bfloat3 memory, an array of it, and a helper taking thread and threadgroup pointers.
#include <metal_stdlib>
using namespace metal;
bfloat sum(threadgroup bfloat3* p, thread bfloat3* q) { q[0].y = p[1].x; return p[0].z + q[0].y; }
kernel void k(device bfloat* o [[buffer(0)]], uint g [[thread_index_in_threadgroup]]) {
    threadgroup bfloat3 t[4];
    t[g & 3] = bfloat3(1.0bf, 2.0bf, 3.0bf);
    t[g & 3][g % 3] = 4;
    t[1].zx = t[0].xy;
    bfloat3 q[2] = {};
    o[g] = sum(t, q);
}
