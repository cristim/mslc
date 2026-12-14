// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// Refs #470: a const reference bound to what a non-const operator[] refers to names the element, not a copy of it:
// it reads the store made after it was bound (compared with Apple by value in the diffcheck kernel).
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_const_reference_local(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; const thread float& r = a[1]; a[1] = 9.0f; out[0] = r; }
