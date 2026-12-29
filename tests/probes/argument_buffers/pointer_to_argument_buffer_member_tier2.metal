// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// REFLECT-COUNT: 1 "argument_buffer": true
// A nested argument-buffer pointer is stored as its 64-bit GPU address even when the kernel does not dereference it.
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> a; };
struct R { device T* t; texture2d<float> b; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.b.read(uint2(0)); }
