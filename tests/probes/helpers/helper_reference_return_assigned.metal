// A struct is assigned through the reference a helper returns.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { int v; };
thread S& self(thread S& s) { return s; }
kernel void helper_reference_return_assigned_rejected(device int* out [[buffer(0)]]) { S s{1}; self(s) = S{9}; out[0] = s.v; }
