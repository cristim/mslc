// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A pointer to an argument buffer reaches element 0: s->m, (*s).m and s[0].m, for a member read from memory and
// for a texture.
// REFLECT: "kind": "Buffer", "metal_index": 0, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "r"
// REFLECT: "address_space": "device", "encoded_length": 16, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ]
// DISASM: OpImageFetch
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(device R* r [[buffer(0)]]) {
    r->p[0] = r->a.read(uint2(0)).x;
    (*r).p[1] = (*r).a.read(uint2(1)).x;
    r[0].p[2] = r[0].a.read(uint2(2)).x;
}
