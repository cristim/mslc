// Pointers to members and array elements of device structs.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int b; int a[3]; };
struct M { float4x4 m; };

static void add(device int *p, int x) { *p += x; }

kernel void address_of_members(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S *s = (device S *)out;
    device S *q = &s[i];
    device int *p = &q->b;
    *p = in[i];
    add(&s[i].b, in[i + 32]);
    device int *e = &s[i].a[0];
    e[1] = in[i + 64];
    add(&s[i].a[1], 1);
    add(&s[i].a[0] + 2, in[i + 96]);
    *e = (e < &s[i].a[2]) ? in[i + 128] : 0;
    device M *ms = (device M *)(out + 128);
    if (i < 8) {
        device float4 *column = &ms[i / 4].m[i % 4];
        *column = float4(in[i]);
    }
}
