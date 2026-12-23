// EXPECT: error a cast to a pointer is lowered in the device and constant address spaces only
// Apple accepts this; mslc lowers no thread pointer cast.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { thread float x = 1; o[0] = *reinterpret_cast<thread uint *>(&x); }
