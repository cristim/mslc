// EXPECT: valid
// MSL 2.23: as_type reads and makes a bfloat's 16 bits, from any type of two bytes.
// DISASM-MATCH: OpCompositeExtract %ushort
// DISASM-MATCH: OpBitcast %ushort %[0-9]+
kernel void k(device ushort* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device const uchar2* c [[buffer(2)]],
    device half* h [[buffer(3)]]) {
    o[0] = as_type<ushort>(b[0]);
    b[1] = as_type<bfloat>(o[1]);
    b[2] = as_type<bfloat>(c[0]);
    h[0] = as_type<half>(b[0]);
}
