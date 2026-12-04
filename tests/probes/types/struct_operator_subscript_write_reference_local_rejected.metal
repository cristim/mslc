// EXPECT: error a non-const reference cannot bind
// Refs #470: thread float& r = a[1]; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_write_reference_local_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; thread float& r = a[1]; r = 9.0f; out[0] = a.v[1]; }
