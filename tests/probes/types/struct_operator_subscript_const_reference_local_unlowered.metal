// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a const reference to what an operator[] with a branching return refers to: the body cannot be inlined, so
// the reference is a copy made at the declaration (listed in known-issues.md), not an error.
struct S { float v[4]; thread float& operator[](int i) thread { if (i > 1) { return v[1]; } return v[i]; } };
kernel void struct_operator_subscript_const_reference_local_unlowered(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; const thread float& x = a[1]; out[0] = x; }
