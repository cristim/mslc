// EXPECT: error converts between mismatching address spaces
// Apple rejects a change of address space.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant float *c [[buffer(1)]]) { o[0] = reinterpret_cast<device uint *>(c)[0]; }
