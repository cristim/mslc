// EXPECT: valid
// MSL 2.2.3, 2.5: each lane of a bfloatN is loaded from and stored to its own ushort, in order, and a
// packed_bfloat3 is stored with alignment 2.
// DISASM-MATCH: OpCompositeExtract %ushort %[0-9]+ 1
// DISASM-MATCH: OpCompositeExtract %ushort %[0-9]+ 2
// DISASM-MATCH: OpCompositeExtract %_struct_[0-9]+ %[0-9]+ 1
// DISASM-MATCH: OpCompositeExtract %_struct_[0-9]+ %[0-9]+ 2
// DISASM-MATCH: OpStore %[0-9]+ %[0-9]+ Aligned 2
kernel void k(device bfloat3* a [[buffer(0)]], device bfloat3* o [[buffer(1)]], device packed_bfloat3* p [[buffer(2)]]) {
    o[0] = a[0];
    p[1] = p[0];
}
