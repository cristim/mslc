// EXPECT: valid
// <metal_limits> declares numeric_limits, which mslc reads as part of <metal_stdlib>.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_limits>
using namespace metal;
kernel void metal_limits_include_accepted(device float *o [[buffer(0)]]) { o[0] = numeric_limits<float>::max(); }
