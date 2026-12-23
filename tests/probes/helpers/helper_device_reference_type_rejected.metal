// EXPECT: error a conversion would make a temporary
// A reference binds without a conversion.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static float f(const device float &x) { return x; }
kernel void k(device int *o [[buffer(0)]], device float *r [[buffer(1)]]) { r[0] = f(o[0]); }
