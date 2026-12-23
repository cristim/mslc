// EXPECT: valid
// The address of a packed member is a pointer to packed vectors, stepping by the packed size.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 pk; };
kernel void address_of_packed_member(device S *s [[buffer(0)]]) { device packed_float3 *p = &s[0].pk; *p = float3(1.0f); }
