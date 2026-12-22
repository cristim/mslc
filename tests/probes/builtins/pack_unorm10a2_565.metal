// EXPECT: valid
// The fields differ in width (10, 10, 10, 2 and 5, 6, 5), so each has its own scale and shift; a 565
// pack is a ushort. The OpLogicalAnd is the tie test of the exact product's rounding, which Apple's GPU does for
// 10a2 and not for 565.
// DISASM: OpLogicalAnd %v4bool
// DISASM-NOT: OpLogicalAnd %v3bool
// DISASM: OpShiftLeftLogical
// DISASM: OpUConvert %ushort
// DISASM-MATCH: OpCompositeConstruct %v4float
// DISASM-MATCH: OpCompositeConstruct %v3half|OpFConvert %v3half
kernel void k(device uint* o [[buffer(0)]], device float4* f4 [[buffer(1)]], device half3* h3 [[buffer(2)]],
    device ushort* s [[buffer(3)]], uint t [[thread_position_in_grid]]) {
    o[t] = pack_float_to_unorm10a2(f4[t]) + pack_half_to_unorm10a2(half4(f4[t]));
    s[t] = pack_float_to_unorm565(float3(f4[t].xyz)) + pack_half_to_unorm565(h3[t]);
    f4[t] = unpack_unorm10a2_to_float(o[t]) + float4(unpack_unorm10a2_to_half(o[t]));
    h3[t] = unpack_unorm565_to_half(s[t]) + half3(unpack_unorm565_to_float(s[t]));
}
