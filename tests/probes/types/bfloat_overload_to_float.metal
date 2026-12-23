// EXPECT: valid
// MSL 2.24: a bfloat converts implicitly to float and not to int, so of these overloads only the float one takes it.
// DISASM-MATCH: OpFunctionCall %float
float pick(float x) { return x; }
float pick(int x) { return x; }
kernel void k(device float* o [[buffer(0)]], device const bfloat* b [[buffer(1)]]) {
    o[0] = pick(b[0]);
}
