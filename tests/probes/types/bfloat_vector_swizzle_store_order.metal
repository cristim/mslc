// EXPECT: valid
// MSL 2.2.1: "v.zx = w" puts w.y in lane 0, keeps lane 1 and puts w.x in lane 2.
// DISASM-MATCH: OpCompositeExtract %_struct_[0-9]+ %[0-9]+ 1[^%]+%[0-9]+ = OpCompositeExtract %_struct_[0-9]+ %[0-9]+ 1[^%]+%[0-9]+ = OpCompositeExtract %_struct_[0-9]+ %[0-9]+ 0[^%]+%[0-9]+ = OpCompositeConstruct
kernel void k(device bfloat3* a [[buffer(0)]], device bfloat2* b [[buffer(1)]]) {
    bfloat3 v = a[0];
    bfloat2 w = b[0];
    v.zx = w;
    a[1] = v;
}
