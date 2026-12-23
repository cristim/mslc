// EXPECT: valid
// A template deduces T from a device argument of a "device T &" parameter.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { int n; float w[3]; };
template<typename T> static void f(device T &x) { x += 1; }
kernel void helper_device_reference_deduced(device S *s [[buffer(0)]], device float *o [[buffer(1)]], device float3 *v [[buffer(2)]], uint i [[thread_position_in_grid]]) { f(o[i]); f(v[i]); f(s[i].n); }
