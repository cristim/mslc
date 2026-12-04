// EXPECT: error this body returns before its last statement
// Refs #470: a body with a branching return; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { if (i > 1) { return v[1]; } return v[i]; } };
kernel void struct_operator_subscript_write_multi_return_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; a[2] = 5.0f; out[0] = a.v[1]; }
