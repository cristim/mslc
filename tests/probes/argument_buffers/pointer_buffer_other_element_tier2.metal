// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct S { M a; M b; };
static float g(constant M &m) { return m.k; }
kernel void k(constant S *s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = g(s[1].b); }
