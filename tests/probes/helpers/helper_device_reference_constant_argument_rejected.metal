// EXPECT: error has to be a variable, an element or a member in device memory
// Apple does not convert between address spaces.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static float f(const device float &x) { return x; }
kernel void k(device float *o [[buffer(0)]], constant float *c [[buffer(1)]]) { o[0] = f(c[0]); }
