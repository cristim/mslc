// EXPECT: valid
// A device reference to an atomic, passed on to another helper.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { atomic_uint n; atomic_int m; uint p; };
static uint f(device atomic_uint &x) { atomic_fetch_add_explicit(&x, 1, memory_order_relaxed); return atomic_load_explicit(&x, memory_order_relaxed); }
static uint g(device atomic_uint &y) { return f(y); }
kernel void helper_device_reference_atomic(device S *s [[buffer(0)]], device atomic_uint *a [[buffer(1)]], device atomic_float *af [[buffer(2)]], device uint *o [[buffer(3)]], uint i [[thread_position_in_grid]]) { o[i] = f(a[i]) + g(s[i].n); atomic_fetch_add_explicit(&s[i].m, -1, memory_order_relaxed); }
