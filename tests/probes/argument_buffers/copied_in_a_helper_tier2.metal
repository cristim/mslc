// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; };
void cp(device R* d, device R* s) { d[1] = s[2]; }
kernel void k(device uint* a [[buffer(0)]], device uint* b [[buffer(1)]]) { cp((device R*)a, (device R*)b); }
