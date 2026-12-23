// EXPECT: valid
// MSL 8.6: an integer above 2^24 reaches a bfloat rounded once: its low bits go into a sticky bit before the
// conversion to float, 64-bit integers being brought under 2^32 first.
// DISASM-MATCH: OpBitwiseAnd %uint %[0-9]+ %uint_4294967040
// DISASM-MATCH: OpShiftRightLogical %ulong %[0-9]+ %ulong_16
// DISASM-MATCH: OpSLessThan %bool
kernel void k(device bfloat* o [[buffer(0)]], device const int* i [[buffer(1)]], device const long* l [[buffer(2)]],
    device const ulong* u [[buffer(3)]]) {
    o[0] = i[0];
    o[1] = bfloat(l[0]);
    o[2] = bfloat(u[0]);
}
