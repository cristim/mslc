// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// MSL 2.13: a pointer member is read from the argument buffer's memory at its offset in the C layout, in which a
// texture takes 8 bytes. The buffer is also an ordinary Buffer at the same index. Ids do not move offsets.
// REFLECT: "kind": "Buffer", "metal_index": 4, "descriptor": { "set": 0, "binding": 0 }, "member": 0, "param_index": 0, "name": "r"
// REFLECT: "kind": "ArgumentBuffer", "metal_index": 4, "param_index": 0, "name": "r", "address_space": "constant", "encoded_length": 40, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: { "name": "a", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
// REFLECT: { "name": "p", "kind": "Pointer", "id": 1, "array_length": 1, "offset": 8, "size": 8,
// REFLECT: { "name": "t", "kind": "Texture", "id": 2, "array_length": 2, "offset": 16, "size": 16,
// REFLECT: { "name": "q", "kind": "Pointer", "id": 6, "array_length": 1, "offset": 32, "size": 8,
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 8
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 3 Offset 32
// DISASM-MATCH: OpTypeStruct %ulong %_ptr_PhysicalStorageBuffer[^ ]* %_arr_ulong_uint_2[_0-9]* %ulong
#include <metal_stdlib>
using namespace metal;
struct Node { float v; };
struct R {
    texture2d<float> a;
    device float* p;
    array<texture2d<float>, 2> t;
    device Node* q [[id(6)]];
};
float first(device float* p) { return p[0]; }
kernel void k(constant R& r [[buffer(4)]], device float* o [[buffer(0)]]) {
    o[0] = r.p[1] + *r.p + first(r.p) + r.q->v + r.a.read(uint2(0)).x + r.t[1].read(uint2(0)).x;
}
