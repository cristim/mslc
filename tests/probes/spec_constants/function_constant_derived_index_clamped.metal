// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_2[_0-9]*
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_4[_0-9]*
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_5[_0-9]*
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ %int_3[_0-9]*
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $1
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $2 $3
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $4 %[A-Za-z0-9_]+
//
// A computed constant is evaluated whether or not the branch that reads it is taken, so its run-time index into
// a file-scope array stays inside it: one dimension (3 long), two (5 by 6) and an array of structs (4 long).
// Each select names its last index.
constant int n [[function_constant(0)]];
struct S { float a; };
constant float tab[3] = { 1.0f, 4.0f, 9.0f };
constant float grid[5][6] = { { 1.0f }, { 2.0f }, { 3.0f }, { 4.0f }, { 5.0f } };
constant S st[4] = { { 1.0f }, { 2.0f }, { 3.0f }, { 4.0f } };
constant float x = tab[n];
constant float y = grid[n][n];
constant float z = st[n].a;
kernel void k(device float* out [[buffer(0)]]) { out[0] = n < 3 ? x + y + z : 0.0f; }
