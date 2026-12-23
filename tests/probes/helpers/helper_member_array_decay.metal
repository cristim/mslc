// A member array in device or constant memory is a pointer to its first element, as a C array is.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v[4]; float3 f[2]; };

static int sum(device const int* p) { return p[0]; }
static float sum(constant const float3* p) { return p[1].x; }

kernel void k(device S* s [[buffer(0)]], constant S* c [[buffer(1)]], device int* out [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    out[0] = sum(s[i].v);
    out[1] = sum(s->v + 1);
    out[2] = int(sum(c->f));
    device int* q = (s + i)->v;
    const device int* r = s[i].v;
    q = s[1].v;
    out[3] = q[0] + r[1];
}
