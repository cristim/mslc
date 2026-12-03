// Writes through p->x on a pointer to a vector: =, op=, ++, --, a swizzle, (p + n)->x, a float3 element (stride 16)
// and a struct's vector member, all as p[0].x does.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int4 v; int tail; };

kernel void pointer_vector_member_write(
    device int4* wide [[buffer(0)]],
    device int3* narrow [[buffer(1)]],
    device S* structs [[buffer(2)]],
    device int* out [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    device int4* p = wide + i * 2;
    p->x = 3;
    p->y = p->x + 1;
    p->z += 2;
    p->w++;
    --p->x;
    p->zw = int2(7, 8);
    (p + 1)->x = 5;
    (p + 1)->x *= 2;
    int t = (p->y = 9);
    device int3* q = narrow + i;
    q->z = t;
    q->xy = int2(3, 4);
    device S* s = structs + i;
    s->v.x = 4;
    s->v.w -= 1;
    out[i] = t + q->x;
}
