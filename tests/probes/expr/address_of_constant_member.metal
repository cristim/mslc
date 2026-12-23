// EXPECT: valid
// The address of a member in constant memory.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct In { float a; float3 v; };
struct S { float b; In in; In arr[3]; atomic_uint n; packed_float3 pk; float data[4]; };
static float get(constant float *p) { return p[0]; }
kernel void address_of_constant_member(constant S &c [[buffer(0)]], device float *o [[buffer(1)]]) {
    constant float *p = &c.data[1];
    o[0] = *p + p[1] + get(&c.in.a) + get(&c.b);
}
