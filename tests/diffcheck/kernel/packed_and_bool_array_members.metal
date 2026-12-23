// Array members of packed vectors, bools and bool vectors in a buffer struct, accessed and copied whole.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { packed_int3 p[3]; packed_int2 q[2][2]; bool b[5]; bool3 v[2]; int n; };

kernel void packed_and_bool_array_members(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S *s = (device S *)out;
    if (i < 4) {
        // Zero both structs first: the copy below need not carry padding bytes over.
        for (uint k = 0; k < sizeof(S) / 4; ++k) {
            ((device int *)&s[i])[k] = 0;
            ((device int *)&s[i + 4])[k] = 0;
        }
        s[i].p[0] = packed_int3(in[i], in[i + 1], in[i + 2]);
        s[i].p[1] = s[i].p[0] + 1;
        s[i].p[2].y = in[i + 3];
        s[i].q[1][0] = int2(in[i + 4], 5);
        s[i].q[0][1] = s[i].q[1][0].yx;
        for (int j = 0; j < 5; ++j) {
            s[i].b[j] = (in[i + 5 + j] & 1) != 0;
        }
        s[i].v[0] = bool3(s[i].b[0], s[i].b[1], true);
        s[i].v[1] = !s[i].v[0];
        s[i].n = s[i].p[1].z + int(s[i].b[4]) + int(s[i].v[1].x);
        S t = s[i];
        t.p[2].x = t.p[0].x;
        s[i + 4] = t;
    }
}
