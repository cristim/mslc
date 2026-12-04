// EXPECT: error this return is not a plain place
// Refs #470: a conditional return; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { return i > 1 ? v[1] : v[0]; } };
kernel void struct_operator_subscript_write_conditional_return_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; a[2] = 5.0f; out[0] = a.v[1]; }
