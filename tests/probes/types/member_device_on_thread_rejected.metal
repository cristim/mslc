// EXPECT: error is marked device, and the object is not in that address space
// A device member function is not callable on a thread object.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x; void set(float v) device { x = v; } };
kernel void member_device_on_thread_rejected(device float *o [[buffer(0)]]) { S s; s.set(1); o[0] = s.x; }
