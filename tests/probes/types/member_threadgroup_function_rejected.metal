// EXPECT: error qualified threadgroup and returns a reference
// Only the subscript returns a reference for a threadgroup object.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float x; threadgroup float& at() threadgroup { return x; } };
kernel void member_threadgroup_function_rejected(device float *o [[buffer(0)]]) { threadgroup S s; o[0] = s.at(); }
