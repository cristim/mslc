// EXPECT: error only an operator[] that returns a reference is lowered there
// Only the subscript is lowered for a threadgroup object.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x; float get() threadgroup { return x; } };
kernel void member_threadgroup_function_rejected(device float *o [[buffer(0)]]) { threadgroup S s; o[0] = s.get(); }
