// EXPECT: error is not the atomic type of parameter
// An atomic_uint does not bind an atomic_int reference.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { atomic_uint n; atomic_int m; uint p; };
static void f(device atomic_int &x) { }
kernel void helper_device_reference_atomic_type_rejected(device S *s [[buffer(0)]], device atomic_uint *a [[buffer(1)]], device atomic_float *af [[buffer(2)]], device uint *o [[buffer(3)]], uint i [[thread_position_in_grid]]) { f(s[i].n); }
