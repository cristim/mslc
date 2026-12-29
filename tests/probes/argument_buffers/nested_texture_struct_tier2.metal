// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A struct of textures nested by value, which makes the outer one an argument buffer with no id and no data.
// REFLECT: "encoded_length": 16, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ], "members"
// REFLECT: { "name": "t.a", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
// REFLECT: { "name": "s", "kind": "Sampler", "id": 1, "array_length": 1, "offset": 8, "size": 8,
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> a; };
struct R { T t; sampler s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.t.a.sample(r.s, float2(0)); }
