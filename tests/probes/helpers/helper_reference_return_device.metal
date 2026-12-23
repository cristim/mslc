// EXPECT: valid
// A device reference return that is only read.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
device int& second(device int* p) { return p[1]; }
kernel void helper_reference_return_device(device int* out [[buffer(0)]]) { out[0] = second(out); }
