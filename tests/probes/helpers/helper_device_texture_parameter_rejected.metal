// EXPECT: error which a helper function does not take yet
// Apple rejects an address space other than thread on a texture parameter.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static float f(device texture2d<float> t) { return t.read(uint2(0)).x; }
kernel void k(device float *o [[buffer(0)]], texture2d<float> t [[texture(0)]]) { o[0] = f(t); }
