// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// DISASM-MATCH: OpStore %[0-9]+ %float_9
// Refs #470: m[1][0]: the second operator[] is called on the row the first refers to, not on a copy of it.
struct Row { float c[2]; thread float& operator[](int j) thread { return c[j]; } };
struct M { Row rows[2]; thread Row& operator[](int i) thread { return rows[i]; } };
kernel void struct_operator_subscript_two_levels(device float* out [[buffer(0)]]) { M m = {{{{1,2}},{{3,4}}}}; m[1][0] = 9.0f; m[0][1] += 2.0f; out[0] = m.rows[1].c[0] + m.rows[0].c[1]; }
