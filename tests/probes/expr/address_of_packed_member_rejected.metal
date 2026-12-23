// EXPECT: error address is not lowered
// The address of a packed member is not lowered.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 pk; };
kernel void address_of_packed_member_rejected(device S *s [[buffer(0)]]) { device packed_float3 *p = &s[0].pk; *p = float3(1.0f); }
