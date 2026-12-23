// A device reference to a bool vector: its bytes are read and written where they are.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { bool3 w; int r; };

static void flip(device bool3& w) { w = !w; }

kernel void device_reference_bool_vector(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S* s = (device S*)out;
    // Start from bools of 0 or 1: any other byte in a bool is not defined to read back as true or false.
    s[i].w = bool3((in[i] & 1) != 0, (in[i] & 2) != 0, (in[i] & 4) != 0);
    flip(s[i].w);
    s[i].r = int(s[i].w.x) + 2 * int(s[i].w.y) + 4 * int(s[i].w.z) + in[i];
}
