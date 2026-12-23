// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %v2int
// DISASM-MATCH-CAPTURED: OpSDiv %v2int %[A-Za-z0-9_]+ $1
//
// A computed remainder by a zero function constant divides by one, as a quotient does.
constant int2 n [[function_constant(0)]];
constant int2 r = int2(7) % n;
kernel void k(device int2* out [[buffer(0)]]) { out[0] = r; }
