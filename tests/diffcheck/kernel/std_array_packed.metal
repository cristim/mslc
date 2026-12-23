// array<T, N> of packed vectors, in buffers, locals, parameters and returns.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { array<packed_int3, 2> p; int n; };

static int total(array<packed_int3, 2> a) { return a[0].x + 2 * a[0].y + 3 * a[0].z + 5 * a[1].x + 7 * a[1].y + 11 * a[1].z; }
static array<packed_int3, 2> swap(array<packed_int3, 2> a) { array<packed_int3, 2> r; r[0] = a[1]; r[1] = a[0]; return r; }

kernel void std_array_packed(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S* s = (device S*)out;
    array<packed_int3, 2> a;
    a[0] = int3(in[i], in[i + 32], 1);
    a[1] = a[0] + int3(2);
    a[1].y += 3;
    s[i].p = a;
    s[i].p[1].z += 4;
    array<packed_int3, 2> b = s[i].p;
    b = swap(b);
    s[i].n = total(b) + total(s[i].p) + int(a.size()) + int(sizeof(a)) * 100;
}
