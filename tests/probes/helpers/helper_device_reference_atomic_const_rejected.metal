// EXPECT: error changes the atomic
// A const atomic reference only reads.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { atomic_uint n; atomic_int m; uint p; };
static void f(const device atomic_uint &x) { atomic_store_explicit(&x, 1, memory_order_relaxed); }
kernel void helper_device_reference_atomic_const_rejected(device S *s [[buffer(0)]], device atomic_uint *a [[buffer(1)]], device atomic_float *af [[buffer(2)]], device uint *o [[buffer(3)]], uint i [[thread_position_in_grid]]) { f(a[i]); }
