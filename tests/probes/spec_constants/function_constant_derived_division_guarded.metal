// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %v2int
// DISASM-MATCH-CAPTURED: OpSDiv %v2int %[A-Za-z0-9_]+ $1
//
// A computed constant is evaluated whether or not the branch that reads it is taken, so its zero divisor
// divides by one.
constant int2 n [[function_constant(0)]];
constant int2 q = int2(7) / n;
kernel void k(device int* out [[buffer(0)]]) { out[0] = n.x != 0 ? q.x : 1; }
