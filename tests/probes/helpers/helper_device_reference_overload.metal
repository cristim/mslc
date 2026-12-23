// EXPECT: valid
// The address space of the argument chooses between device, thread and constant references: the return types
// differ, so another choice would not convert.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
static int f(device float &x) { return 1; }
static int2 f(thread float &x) { return int2(2); }
static int3 f(constant float &x) { return int3(3); }
kernel void helper_device_reference_overload(device int *a [[buffer(0)]], device float *d [[buffer(1)]],
    constant float &c [[buffer(2)]], device int2 *b [[buffer(3)]], device int3 *e [[buffer(4)]]) {
    float t = 0;
    a[0] = f(d[0]); b[0] = f(t); e[0] = f(c);
}
