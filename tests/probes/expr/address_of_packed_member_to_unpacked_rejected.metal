// A pointer to a packed member is not a pointer to the unpacked vector.
// EXPECT: error not the same element type
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 p; int n; };
static void f(device float3* p) { *p = float3(1.0f); }
kernel void k(device S* s [[buffer(0)]]) { f(&s->p); }
