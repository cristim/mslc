// EXPECT: valid
// DISASM-CAPTURE: (%[A-Za-z0-9_]+) = OpSelect %int
// DISASM-MATCH-CAPTURED: OpAccessChain %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ $1
//
// A computed constant is evaluated whether or not the branch that reads it is taken, so its run-time index into
// a file-scope array stays inside it, for a one- and a two-dimensional array and an array of structs.
constant int n [[function_constant(0)]];
struct S { float a; };
constant float tab[2] = { 1.0f, 4.0f };
constant float grid[2][2] = { { 1.0f, 2.0f }, { 3.0f, 4.0f } };
constant S st[2] = { { 1.0f }, { 2.0f } };
constant float x = tab[n];
constant float y = grid[n][n];
constant float z = st[n].a;
kernel void k(device float* out [[buffer(0)]]) { out[0] = n < 2 ? x + y + z : 0.0f; }
