// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// MSL 2.13: a data member beside a texture, read from the buffer's memory at its offset in the C layout.
// REFLECT: "kind": "Buffer", "metal_index": 0, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "r"
// REFLECT: "address_space": "constant", "encoded_length": 32, "alignment": 16, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: { "name": "a", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
// REFLECT: { "name": "k", "kind": "Data", "id": 1, "array_length": 1, "offset": 16, "size": 16, "type": "float4" }
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; float4 k; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.a.read(uint2(0)) * r.k; }
