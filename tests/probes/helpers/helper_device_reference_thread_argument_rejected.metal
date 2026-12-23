// EXPECT: error has to be a variable, an element or a member in device memory
// Apple rejects a thread variable as the argument of a device reference.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static void f(device float &x) { x = 1.0; }
kernel void k(device float *o [[buffer(0)]]) { float t; f(t); o[0] = t; }
