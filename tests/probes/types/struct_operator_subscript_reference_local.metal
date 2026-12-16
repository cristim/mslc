// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Function_[A-Za-z_0-9]+ %[0-9]+ %uint_0[0-9_]* %[0-9]+
// DISASM-MATCH-CAPTURED: OpStore $1 %float_9
// DISASM-NOT: OpFunctionCall
// Refs #470: thread float& r = a[1] names the element the non-const operator[] refers to, so a store through r lands in a.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_reference_local(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; thread float& r = a[1]; r = 9.0f; out[0] = a.v[1]; }
