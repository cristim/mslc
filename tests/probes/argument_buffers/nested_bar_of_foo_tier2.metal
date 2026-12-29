// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// MSL 2.13's own Bar of two Foo: the ids are recursive (t1 and t2 are 1 and 3, then 5 and 7) and the offsets
// are those MTLArgumentEncoder gives (length 32, alignment 8, ids 1, 3, 5, 7 at 0, 8, 16, 24).
// The address block is binding 0, so the textures are 1 to 4.
// REFLECT: "name": "b", "address_space": "constant", "encoded_length": 32, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ], "members"
// REFLECT: { "name": "foo1.t1", "kind": "Texture", "id": 1, "array_length": 1, "offset": 0, "size": 8, "descriptor": { "set": 0, "binding": 1 }
// REFLECT: { "name": "foo1.t2", "kind": "Texture", "id": 3, "array_length": 1, "offset": 8, "size": 8, "descriptor": { "set": 0, "binding": 2 }
// REFLECT: { "name": "foo2.t1", "kind": "Texture", "id": 5, "array_length": 1, "offset": 16, "size": 8, "descriptor": { "set": 0, "binding": 3 }
// REFLECT: { "name": "foo2.t2", "kind": "Texture", "id": 7, "array_length": 1, "offset": 24, "size": 8, "descriptor": { "set": 0, "binding": 4 }
// DISASM: DescriptorSet 2
// DISASM: OpLoad %ulong
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> t1 [[id(1)]]; texture2d<float> t2 [[id(3)]]; };
struct Bar { Foo foo1; Foo foo2; };
kernel void k(constant Bar &b [[buffer(0)]], device float4 *o [[buffer(1)]]) { o[0] = b.foo2.t2.read(uint2(0)); }
