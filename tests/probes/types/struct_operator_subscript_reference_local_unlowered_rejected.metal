// EXPECT: error this body returns before its last statement
// Refs #470: thread float& r = a[1] through an operator[] with a branching return; Apple accepts it, mslc cannot
// inline the body and diagnoses the reference rather than binding it to a copy.
struct S { float v[4]; thread float& operator[](int i) thread { if (i > 1) { return v[1]; } return v[i]; } };
kernel void struct_operator_subscript_reference_local_unlowered_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; thread float& r = a[1]; r = 9.0f; out[0] = a.v[1]; }
