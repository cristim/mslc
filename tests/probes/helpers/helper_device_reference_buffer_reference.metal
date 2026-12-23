// EXPECT: valid
// A whole buffer bound by reference is a device struct that a device reference parameter can name.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x[4]; };
static void set(device S &s) { s.x[1] = 1.0f; }
kernel void helper_device_reference_buffer_reference(device S &s [[buffer(0)]]) { set(s); }
