// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// One [[id]] makes a struct of data an argument buffer: an ordinary buffer with an entry that gives the ids.
// REFLECT: "kind": "Buffer", "metal_index": 0,
// REFLECT: "kind": "ArgumentBuffer", "metal_index": 0, "param_index": 0, "name": "r", "address_space": "constant", "encoded_length": 16, "alignment": 16, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: { "name": "k", "kind": "Data", "id": 7, "array_length": 1, "offset": 0, "size": 16, "type": "float4" }
#include <metal_stdlib>
using namespace metal;
struct R { float4 k [[id(7)]]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.k; }
