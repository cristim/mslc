// Device references to bool and packed vector places.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { bool b; packed_int3 p; bool bv[3]; int r; };

static void flip(device bool& b) { b = !b; }
static void set(device bool& b, bool v) { b = v; }
static void bump(device packed_int3& p) { p = int3(p) + 1; p.y += 10; }
static int rd(const device packed_int3& p) { return p.x + 3 * p[1] + 5 * p[2]; }

kernel void device_reference_bool_and_packed(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S* s = (device S*)out;
    device packed_int3* a = (device packed_int3*)(out + 192);
    // Start from bools of 0 or 1: any other byte in a bool is not defined to read back as true or false.
    s[i].b = (in[i] & 2) != 0;
    s[i].bv[1] = (in[i] & 4) != 0;
    flip(s[i].b);
    flip(s[i].bv[1]);
    set(s[i].bv[2], (in[i] & 1) != 0);
    bump(s[i].p);
    int extra = 0;
    if (i < 21) {
        bump(a[i]);
        extra = rd(a[i]);
    }
    s[i].r = rd(s[i].p) + int(s[i].b) + 2 * int(s[i].bv[1]) + extra;
}
