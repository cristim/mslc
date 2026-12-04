// EXPECT: error this body returns before its last statement
// Refs #470: a return inside a loop; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { for (int j = 0; j < 4; ++j) { if (j == i) return v[j]; } return v[0]; } };
kernel void struct_operator_subscript_write_loop_return_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; a[2] = 5.0f; out[0] = a.v[2]; }
