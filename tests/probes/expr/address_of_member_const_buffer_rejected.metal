// EXPECT: error is const, and parameter "p" is a pointer that can change it
// The address of a member of a const buffer does not make it writable.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float b; };
kernel void address_of_member_const_buffer_rejected(const device S *s [[buffer(0)]]) { device float *p = &s[0].b; *p = 1.0f; }
