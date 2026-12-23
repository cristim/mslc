// EXPECT: error returns a reference to device memory, which cannot be bound to a place in another address space
// The place returned has to be in the address space the reference names.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x[4]; device float& operator[](int i) device { thread float y = 0; return y; } };
kernel void member_reference_return_wrong_space_rejected(device S &s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = s[1]; }
