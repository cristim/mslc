// array<T, N> of packed vectors in buffer memory (MSL 2.12.1, 2.2.3): whole-array copies between buffer and
// local, elements, components and a nested array, so a wrong stride or offset changes the output.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=3 elems=512

struct S {
    array<packed_float3, 2> a;
    array<array<packed_float2, 2>, 2> c;
    float tail;
};

kernel void std_array_packed(device const S *s [[buffer(0)]], device S *d [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    array<packed_float3, 2> a = s[i].a;
    array<array<packed_float2, 2>, 2> c = s[i].c;
    d[i].a[0] = a[1];
    d[i].a[1] = a[0] + a[1];
    d[i].c = c;
    d[i].c[0][1] = c[1][0];
    d[i].c[1][0].y = c[0][0].x;
    d[i].tail = s[i].tail + float(sizeof(S));
}
