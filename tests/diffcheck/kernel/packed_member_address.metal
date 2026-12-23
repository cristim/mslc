// Pointers to packed vector members in device memory: loads, stores and steps of 12 bytes.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { packed_int3 p[2]; int n; };
struct T { int n; packed_int3 q; };

static void set(device packed_int3* p, int3 v) { *p = v; }

kernel void packed_member_address(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device packed_int3* a = (device packed_int3*)out;
    device packed_int3* q = &a[i];
    *q = int3(in[i], in[i + 32], 1);
    device T* t = (device T*)(out + 96);
    device packed_int3* r = &t[i].q;
    *r = int3(*q) + 1;
    r[0].y += 5;
    set(&t[i].q, int3(*r) * 2);
    device S* s = (device S*)(out + 96 + 128);
    if (i < 3) {
        device packed_int3* m = &s[i].p[0];
        m[1] = int3(in[i + 64], 2, 3);
        *(m + 1) += int3(1);
        s[i].n = m[1].x + (m + 1)->y;
    }
}
