// array<T, N> takes a packed vector element, laid out as the packed C array is.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { array<packed_float3, 4> p; array<packed_int3, 2> q; };

static float sum(array<packed_float3, 4> a) { return a[0].x + a[3].z; }

kernel void k(device S* s [[buffer(0)]], constant S* c [[buffer(1)]], device float* out [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    array<packed_float3, 4> a = c->p;
    s[i].p = a;
    s[i].q[1] = int3(c->q[0]);
    out[i] = sum(s[i].p) + sum(c->p);
}
