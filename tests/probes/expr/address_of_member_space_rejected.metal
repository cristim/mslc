// EXPECT: error Metal does not convert between address spaces
// A constant member is not a device pointer.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float b; };
kernel void address_of_member_space_rejected(constant S &s [[buffer(0)]]) { device float *p = &s.b; *p = 1.0f; }
