// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// Tier 2 stores the texture handle with the data.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; };
kernel void k(device uint* a [[buffer(0)]], device uint* b [[buffer(1)]]) { *(device R*)a = *(device R*)b; }
