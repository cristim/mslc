// EXPECT: valid
// <metal_type_traits> reads as <metal_stdlib>.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_type_traits>
using namespace metal;
kernel void metal_type_traits_include_accepted(device float *o [[buffer(0)]]) { static_assert(is_same<float, float>::value, ""); o[0] = 1.0; }
