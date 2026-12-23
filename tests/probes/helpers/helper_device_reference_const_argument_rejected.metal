// EXPECT: error is a reference that can change it
// A non-const reference cannot bind const memory.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static void f(device float &x) { x = 1.0; }
kernel void k(const device float *o [[buffer(0)]]) { f(o[0]); }
