// EXPECT: valid
// MSL 2.2.3: lane n of a bfloat3 is the ushort n of its storage; reversed lanes would be valid SPIR-V too.
// DISASM-CAPTURE: OpCompositeExtract %ushort %[0-9A-Za-z_]+ 1[^%]+(%[0-9A-Za-z_]+) = OpCompositeConstruct %_struct_
// DISASM-CAPTURE: OpCompositeExtract %ushort %[0-9A-Za-z_]+ 2[^%]+(%[0-9A-Za-z_]+) = OpCompositeConstruct %_struct_
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %_arr_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ $1 $2
kernel void k(device const bfloat3* a [[buffer(0)]], device bfloat3* o [[buffer(1)]]) {
    o[0] = a[0];
}
