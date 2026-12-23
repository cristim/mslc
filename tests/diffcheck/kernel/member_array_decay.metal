// A member array in device or constant memory used as a pointer to its first element.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int n; int v[4]; int pad[3]; };

static int sum(device const int* p) { return p[0] + p[1] + p[2] + p[3]; }
static void put(device int* p, int x) { p[0] = x; p[1] += x; }

kernel void member_array_decay(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S* s = (device S*)out + i;
    device const S* c = (device const S*)in + (i & 7);
    int a = sum(c->v);
    put(s->v, a + in[i]);
    device int* q = s->v;
    q[2] += sum(c->v + 1);
    device const int* r = c->v + 2;
    s->v[3] += r[0] + *(c->v + 3);
    auto t = c->v;
    s->n = t[1] + sum(s->v);
}
