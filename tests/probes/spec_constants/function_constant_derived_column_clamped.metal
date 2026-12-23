// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_1[_0-9]*
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $1
//
// A computed constant's run-time column of a file-scope matrix stays inside it.
constant int n [[function_constant(0)]];
constant float2x2 m = float2x2(1.0f);
constant float2 x = m[n];
kernel void k(device float2* out [[buffer(0)]]) { out[0] = n < 2 ? x : float2(0.0f); }
