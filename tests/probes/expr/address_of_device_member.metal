// EXPECT: valid
// The address of a member or array element in device memory, as a pointer local and a pointer argument.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct In { float a; float3 v; };
struct S { float b; In in; In arr[3]; atomic_uint n; packed_float3 pk; float data[4]; };
static void set(device float *p, float x) { *p = x; }
kernel void address_of_device_member(device S *s [[buffer(0)]], device float *o [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    auto p = &s[i].b;
    *p = 1.0f;
    device In *q = &s[i].in;
    q->a = 2.0f;
    device float3 *v = &q->v;
    *v = float3(3.0f);
    device float &r = s[i].b;
    set(&r, 4.0f);
    set(&(s + i)->in.a, 5.0f);
    set(&s[i].arr[1].a, 6.0f);
    set(&s[i].data[1] + 1, 7.0f);
    device float *a = &s[i].data[0];
    device float *b = &s[i].data[2];
    o[0] = b > a ? *a : *b;
    atomic_fetch_add_explicit(&s[i].n, 1u, memory_order_relaxed);
}
