// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(device uint* o [[buffer(0)]]) { ((device R*)o)->a; }
