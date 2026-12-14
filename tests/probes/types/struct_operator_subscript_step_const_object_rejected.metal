// EXPECT: error expression is not assignable
// Refs #470: a const object selects the const operator[], so ++ has no place; Apple: "expression is not assignable".
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_step_const_object_rejected(device float* out [[buffer(0)]]) { const S a = {{1,2,3,4}}; out[0] = a[1]++; }
