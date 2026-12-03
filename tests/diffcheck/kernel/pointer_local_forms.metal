// Pointer locals of every form a device pointer takes: auto, *(p + n), p++ and --p as values, (p - 1)[0]
// and (p - 1)->m on structs, p->x on a vector pointer.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int a; int b; };

kernel void pointer_local_forms(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    device const S* structs [[buffer(2)]],
    device const int3* vectors [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    auto p = in + i + 2;
    int sum = *(p + 1) - *(p - 1) + p[3];
    device const int* q = in + i;
    sum += *q++ * 3;
    sum += *q++ * 5;
    sum += *++q;
    sum += *q--;
    sum += *--q;
    device const S* s = structs + i + 1;
    sum += (s - 1)->a + (s - 1)[0].b + (s + 1)->b;
    device const int3* v = vectors + i;
    sum += v->x * 7 + v->z + (v + 1)->y;
    out[i] = sum;
}
