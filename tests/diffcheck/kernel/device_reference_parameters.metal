// Helpers that read and write through device references, including two references to one element.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int a; int b; };

static void add(device S &s, const device int &x) { s.a += x; s.b -= x; }
static void twice(device int &x, device int &y) { x += 1; y += x; }

kernel void device_reference_parameters(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S *s = (device S *)out;
    s[i].a = in[i];
    s[i].b = in[i + 32];
    add(s[i], in[i + 64]);
    twice(s[i].a, s[i].a);
    twice(out[64 + i], out[64 + i]);
}
