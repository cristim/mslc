// EXPECT: error Apple deduces a const type
// A const object would deduce a const T, which is not lowered.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { int n; float w[3]; };
template<typename T> static void f(device T &x) { x += 1; }
kernel void helper_device_reference_deduced_const_rejected(const device float *o [[buffer(0)]]) { f(o[0]); }
