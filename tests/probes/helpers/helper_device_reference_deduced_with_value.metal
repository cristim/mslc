// EXPECT: valid
// The deduced T also takes a by-value argument.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { int n; float w[3]; };
template<typename T> static void h(device T &x, T y) { x += y; }
kernel void helper_device_reference_deduced_with_value(device S *s [[buffer(0)]], device float *o [[buffer(1)]], device float3 *v [[buffer(2)]], uint i [[thread_position_in_grid]]) { h(o[i], 2.0f); device float &r = o[i+1]; h(r, o[i]); }
