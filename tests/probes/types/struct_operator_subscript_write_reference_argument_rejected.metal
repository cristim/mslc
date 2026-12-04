// EXPECT: error temporary
// Refs #470: passing a[1] to a thread float& parameter; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
kernel void struct_operator_subscript_write_reference_argument_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; mut(a[1]); out[0] = a.v[1]; }
