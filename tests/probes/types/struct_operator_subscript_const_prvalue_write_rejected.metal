// EXPECT: error expression is not assignable
// Refs #470: a const prvalue selects the const operator[]; Apple: "expression is not assignable".
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
const S make() { return S{{1,2,3,4}}; }
kernel void struct_operator_subscript_const_prvalue_write_rejected(device float* out [[buffer(0)]]) { make()[1] = 2.0f; out[0] = 1; }
