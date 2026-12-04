// EXPECT: error expression is not assignable
// Refs #470: a write through operator[] on a prvalue; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_write_prvalue_receiver_rejected(device float* out [[buffer(0)]]) { S{{1,2,3,4}}[1] = 9.0f; out[0] = 1; }
