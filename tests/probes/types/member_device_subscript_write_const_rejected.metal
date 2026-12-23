// EXPECT: error cannot store through
// The const overload gives a read-only reference.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x[4]; device float& operator[](int i) device { return x[i]; }
    const device float& operator[](int i) const device { return x[i]; } };
kernel void member_device_subscript_write_const_rejected(const device S &s [[buffer(0)]]) { s[1] = 2; }
