// EXPECT: error expression is not assignable
// Writing through the reference a helper returns is not lowered; reading it as a value must not hide that.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
device int& second(device int* p) { return p[1]; }
kernel void helper_reference_return_device_write_rejected(device int* out [[buffer(0)]]) { second(out) = 3; }
