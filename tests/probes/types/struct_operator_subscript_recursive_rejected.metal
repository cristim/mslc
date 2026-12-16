// EXPECT: error recursive call
// Refs #470: an operator[] that calls itself cannot be inlined; Apple accepts it, mslc diagnoses it (SPIR-V has no
// recursion).
struct S { float v[4]; thread float& operator[](int i) thread { (*this)[i] = 1.0f; return v[i]; } };
kernel void struct_operator_subscript_recursive_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; a[1] = 2.0f; out[0] = a.v[1]; }
