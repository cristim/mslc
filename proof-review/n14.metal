// EXPECT valid layout and guards: sizeof 32, a load behind a null test only on its own branch, atomics by every spelling
#include <metal_stdlib>
using namespace metal;
struct C { uint pad; atomic_uint n; atomic_int a[2]; };
struct S { char c; device C *p; device S *next; ushort t; };
kernel void s14(device S *s [[buffer(0)]], device uint *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    o[0] = sizeof(S);
    o[1] = i > 2 ? s->next->p->pad : 0u;
    atomic_fetch_add_explicit(&s->next->p->n, 1u, memory_order_relaxed);
    atomic_store_explicit(&s->next->p[i].a[1], 4, memory_order_relaxed);
    if (s->next != s && s->next->t > 1) { s->next->next = s; }
}
