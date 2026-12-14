// EXPECT: valid
// DISASM-MATCH: OpStore %[0-9]+ %float_9
// Refs #470: a write through a non-const operator[] on a prvalue lands in the temporary, as on Apple.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_write_prvalue_receiver(device float* out [[buffer(0)]]) { S{{1,2,3,4}}[1] = 9.0f; out[0] = 1; }
