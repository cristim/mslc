// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: reading m[1][0] through two non-const operator[]: the first is inlined as the receiver of the second,
// which base mslc refused ("the result of a call that returns a reference").
struct Row { float c[2]; thread float& operator[](int j) thread { return c[j]; } };
struct M { Row rows[2]; thread Row& operator[](int i) thread { return rows[i]; } };
kernel void struct_operator_subscript_two_levels_read(device float* out [[buffer(0)]]) { M m = {{{{1,2}},{{3,4}}}}; out[0] = m[1][0]; }
