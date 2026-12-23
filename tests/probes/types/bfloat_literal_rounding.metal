// EXPECT: valid
// MSL 2.1: a bf literal rounds to nearest even: 1.00390625 ties down, 1.01171875 ties up, 3.5e38 overflows to
// infinity and 1e-40 is the smallest subnormal.
// DISASM-MATCH: OpConstant %ushort 16256[^0-9]
// DISASM-MATCH: OpConstant %ushort 16258[^0-9]
// DISASM-MATCH: OpConstant %ushort 32640[^0-9]
// DISASM-MATCH: OpConstant %ushort 1[^0-9]
kernel void k(device bfloat* o [[buffer(0)]]) {
    o[0] = 1.00390625bf;
    o[1] = 1.01171875bf;
    o[2] = 3.5e38bf;
    o[3] = 1e-40bf;
}
