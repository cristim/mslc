// EXPECT: valid
// Every form of device place binds a device reference: an element, a whole reference parameter, *(p + n), a
// local reference, a pointer element and a member of a nested array.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float a[4]; };
static void inc(device float &x) { x += 1.0; }
static void pass(device float &x) { inc(x); }
kernel void helper_device_reference_places(device float *o [[buffer(0)]], device float &s [[buffer(1)]],
    device S *t [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    inc(o[i]); inc(s); inc(*(o + 1));
    device float &r = o[2]; pass(r);
    device float *p = o + 3; inc(*p); inc(p[2]);
    inc(t[i].a[1]); inc(t->a[i & 3]);
}
