// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_2[_0-9]*
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $1
//
// A computed constant's run-time index into an array of a braced struct value stays inside it.
constant int n [[function_constant(0)]];
struct S { float a[3]; };
constant float x = S{ { 1.0f, 2.0f, 3.0f } }.a[n];
kernel void k(device float* out [[buffer(0)]]) { out[0] = n < 3 ? x : 0.0f; }
