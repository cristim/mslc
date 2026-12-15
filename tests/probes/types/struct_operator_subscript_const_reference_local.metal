// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Function_[A-Za-z_0-9]+ %[0-9]+ %uint_0[0-9_]* %[0-9]+
// DISASM-MATCH-CAPTURED: OpLoad %float $1[^A-Za-z0-9]*OpStore %[0-9]+ %[0-9]+ Aligned
// DISASM-NOT: OpFunctionCall
// Refs #470: a const reference bound to what a non-const operator[] refers to names the element, not a copy of it:
// it reads the store made after it was bound (compared with Apple by value in the diffcheck kernel).
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_const_reference_local(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; const thread float& r = a[1]; a[1] = 9.0f; out[0] = r; }
