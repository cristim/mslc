// Thread pointer locals into a local array: a, a + n, n + a, p + n, p - n, p[i], *p, p->m, and p->x writes.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int4 v; int n; };

kernel void pointer_local_thread_array(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    int loc[8];
    for (int k = 0; k < 8; ++k) loc[k] = in[i + k];
    thread int* p = loc + 1;
    thread int* q = p + 2;
    int sum = p[0] + *q + (q - 1)[0] + *(1 + p);
    p[1] = sum;
    *q += 2;
    thread const int* c = 2 + p;
    sum += *c + loc[2] + loc[3];

    S ss[3];
    for (int k = 0; k < 3; ++k) { ss[k].v = int4(in[i + k]); ss[k].n = k; }
    thread S* sp = ss + 1;
    sp->v = int4(1, 2, 3, 4);
    sp->v.y = 7;
    sp->n += 5;
    (sp + 1)->v.x = sp->n;
    sum += ss[1].v.y + sp->n + sp->v.w + ss[2].v.x + (sp - 1)->n;

    int4 vs[2] = { int4(1), int4(in[i]) };
    thread int4* vp = vs + 1;
    vp->x = 9;
    vp->zw += int2(1, 2);
    sum += vs[1].x + vs[1].z + vs[1].w;
    out[i] = sum;
}
