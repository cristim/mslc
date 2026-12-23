// EXPECT: error cannot be read as an ordinary value
// An atomic is read through its functions.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { atomic_uint n; atomic_int m; uint p; };
static uint f(device atomic_uint &x) { uint v = x; return v; }
kernel void helper_device_reference_atomic_value_rejected(device S *s [[buffer(0)]], device atomic_uint *a [[buffer(1)]], device atomic_float *af [[buffer(2)]], device uint *o [[buffer(3)]], uint i [[thread_position_in_grid]]) { o[i] = f(a[i]); }
