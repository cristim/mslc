// EXPECT: error is not a pointer into an array
// Refs #470: &a[1] through an overloaded operator[]; Apple accepts it, mslc diagnoses it.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_address_of_result_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; thread float* p = &a[1]; *p = 9.0f; out[0] = a.v[1]; }
