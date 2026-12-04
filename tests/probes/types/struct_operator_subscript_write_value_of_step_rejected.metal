// EXPECT: error is not lowered
// Refs #470: the value of a post-increment through operator[]; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_write_value_of_step_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; out[0] = a[1]++; }
