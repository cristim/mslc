// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct R { float k [[id(0)]]; };
kernel void k(constant R* r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r[1].k; }
