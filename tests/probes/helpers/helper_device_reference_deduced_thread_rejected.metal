// EXPECT: error no matching function
// A thread argument does not match "device T &".
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { int n; float w[3]; };
template<typename T> static void f(device T &x) { x += 1; }
kernel void helper_device_reference_deduced_thread_rejected(device S *s [[buffer(0)]], device float *o [[buffer(1)]], device float3 *v [[buffer(2)]], uint i [[thread_position_in_grid]]) { float t = 0; f(t); }
