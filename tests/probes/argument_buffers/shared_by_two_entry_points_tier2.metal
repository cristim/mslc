// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// Two entry points take one argument buffer type, by reference and by pointer.
// REFLECT-COUNT: 2 "encoded_length": 16, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ]
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void first(constant R& r [[buffer(0)]]) { r.p[0] = r.a.read(uint2(0)).x; }
kernel void second(constant R* r [[buffer(1)]]) { r->p[1] = r->a.read(uint2(0)).x; }
