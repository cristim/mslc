// EXPECT: error is const, and parameter "this" is a reference that can change it
// A non-const device member function is not callable on a const device object.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x; void set(float v) device { x = v; } };
kernel void member_device_non_const_on_const_rejected(const device S &s [[buffer(0)]]) { s.set(1); }
