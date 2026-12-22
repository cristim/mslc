// EXPECT: valid
// DISASM: OpConvertSToF %float
// DISASM: OpSLessThan %bool
// DISASM-NOT: OpConvertUToF
// DISASM-NOT: OpULessThan
//
// A scalar constant computed from a function constant used as an index stays signed afterwards: it is one
// value for the whole module, so
// float(x), x < 0 and a ?: that yields it must still see an int (MSL 5.8).
constant int n [[function_constant(0)]];
constant int m = n + 1;
kernel void k(device float* out [[buffer(0)]], device int* ints [[buffer(1)]]) {
	out[m] = 1.0f;
	out[1] = float(m);
	out[2] = m < 0 ? 5.0f : 6.0f;
	ints[2] = ints[3] > 0 ? m : ints[4];
}
