// EXPECT: valid
// MSL 2.2, 2.2.3, 2.5: a bfloatN in a buffer is n ushorts, 2 bytes apart. bfloat2, 3 and 4 take 4, 8 and 8 bytes,
// aligned as much; packed_bfloat2, 3 and 4 take 4, 6 and 8, aligned to 2.
// DISASM-MATCH: OpDecorate %_arr_ushort_uint_3[_0-9]* ArrayStride 2
// DISASM-MATCH: OpDecorate %_runtimearr__arr_ushort_uint_3[_0-9]* ArrayStride 8
// DISASM-MATCH: OpDecorate %_runtimearr__arr_ushort_uint_3[_0-9]* ArrayStride 6
// DISASM-MATCH: OpDecorate %_runtimearr__arr_ushort_uint_2[_0-9]* ArrayStride 4
// DISASM-MATCH: OpDecorate %_runtimearr__arr_ushort_uint_4[_0-9]* ArrayStride 8
// DISASM-MATCH: OpLoad %_arr_ushort_uint_3[_0-9]* %[0-9]+ Aligned 8
// DISASM-MATCH: OpLoad %_arr_ushort_uint_3[_0-9]* %[0-9]+ Aligned 2
// DISASM-MATCH: OpStore %[0-9]+ %[0-9]+ Aligned 8
// DISASM-MATCH: OpLoad %_arr_ushort_uint_2[_0-9]* %[0-9]+ Aligned 4
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_ushort
// DISASM-NOT: SPV_KHR_bfloat16
kernel void k(device bfloat2* a2 [[buffer(0)]], device bfloat3* a3 [[buffer(1)]], device bfloat4* a4 [[buffer(2)]],
    device packed_bfloat2* p2 [[buffer(3)]], device packed_bfloat3* p3 [[buffer(4)]],
    device packed_bfloat4* p4 [[buffer(5)]], constant bfloat3& c [[buffer(6)]], device bfloat3& r [[buffer(7)]],
    threadgroup bfloat3* tg [[threadgroup(0)]], uint g [[thread_position_in_grid]]) {
    static_assert(sizeof(bfloat2) == 4 && sizeof(bfloat3) == 8 && sizeof(bfloat4) == 8, "size");
    static_assert(sizeof(packed_bfloat3) == 6 && alignof(packed_bfloat3) == 2 && alignof(bfloat3) == 8, "layout");
    bfloat3 v = a3[g];
    tg[g] = v + c;
    a3[g + 1] = tg[g];
    p3[g + 1] = p3[g];
    p3[g].y = v.x;
    p3[g].xz = v.zy;
    p3[g][g & 1] = p3[g][2];
    a3[g][1] = c.z;
    a3[g][g & 1] += 1;
    a2[g] += a2[g + 1];
    p2[g] = a2[g];
    a4[g] = bfloat4(p4[g].wzyx);
    r.x = c[g & 1];
    r += v;
    a4[g + 1].zw = p2[g + 1];
}
