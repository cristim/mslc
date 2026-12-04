// Thread pointer locals into a local array: &a[i], auto, a decayed array, p + n, ++/--/+=, a conditional of two
// pointers, a pointer difference, comparison in a loop, p->m on structs and vectors, and writes through each.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int4 v; int n; };

int twice(int x) { return 2 * x; }

kernel void pointer_local_thread_array(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    int loc[8];
    for (int k = 0; k < 8; ++k) loc[k] = in[i + k];
    thread int* p = &loc[1];
    auto q = &loc[3];
    int sum = p[0] + *q + q[1] * 3;
    ++p;
    *p = sum;
    p[1] += 2;
    --q;
    q -= 1;
    thread int* e = loc + 8;
    for (thread int* it = loc; it != e; ++it) sum += *it * (int)(it - loc);
    sum += (int)(e - p) + *(p - 1) + (p - 2)[0];
    p = in[i] > 0 ? &loc[0] : &loc[5];
    sum += *p++ * 7;
    sum += *--p;
    thread const int* c = p + 2;
    sum += *c + (c < e ? 1 : 0) + (p == c ? 100 : 0);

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
    thread int* r = loc + 2;
    *r++ = *r;
    r[0] = *r++;
    *r++ += twice(*r);
    sum += loc[2] + loc[3] + loc[4] + twice(r[-1]) + (int)(r - loc);
    out[i] = sum;
}
