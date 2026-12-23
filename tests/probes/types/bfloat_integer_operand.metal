// EXPECT: valid
// MSL 2.24, 3.1: an integer beside a bfloat converts to bfloat before the operator, so 257 compares equal to a
// bfloat 256. The rounding of the integer is the only rounding this kernel has.
// DISASM-MATCH: OpUGreaterThan %bool %[0-9]+ %uint_2139095040
kernel void k(device const bfloat* a [[buffer(0)]], device const int* n [[buffer(1)]], device uint* e [[buffer(2)]]) {
    e[0] = a[0] == n[0];
}
