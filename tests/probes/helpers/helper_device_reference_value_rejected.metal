// EXPECT: error has to be a variable, an element or a member in device memory
// A value has no device address to name.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static float f(const device float &x) { return x; }
kernel void k(device float *o [[buffer(0)]]) { o[0] = f(1.0); }
