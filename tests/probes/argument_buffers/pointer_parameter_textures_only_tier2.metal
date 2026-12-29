// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// Tier 2 reads resource IDs from memory even when there are no data members.
// REFLECT: "address_space": "constant", "encoded_length": 8, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ], "members"
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
kernel void k(constant R* r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r->a.read(uint2(0)); }
