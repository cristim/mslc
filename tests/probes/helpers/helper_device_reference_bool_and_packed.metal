// A device reference to a bool or a packed vector names the place in memory.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { bool b; packed_float3 p; };

static void flip(device bool& b) { b = !b; }
static void bump(device packed_float3& p) { p = float3(p) + 1.0f; }
static float read(const device packed_float3& p, const device bool& b) { return b ? p.x : p[2]; }

kernel void k(device S* s [[buffer(0)]], device bool* bs [[buffer(1)]], device packed_float3* ps [[buffer(2)]],
    device float* out [[buffer(3)]], uint i [[thread_position_in_grid]])
{
    flip(s[i].b);
    flip(bs[i]);
    bump(s[i].p);
    bump(ps[i]);
    out[i] = read(ps[i], bs[i]);
}
