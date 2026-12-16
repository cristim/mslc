// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Function_[A-Za-z_0-9]+ %[0-9]+ %uint_0[0-9_]* %[0-9]+
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ %[0-9]+[^A-Za-z]*OpLoad %float %[0-9]+[^A-Za-z]*OpStore $1 %
// Refs #470: a[1] through a non-const operator[] passed to a thread float& parameter: the helper writes the element.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
kernel void struct_operator_subscript_reference_argument(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; mut(a[1]); out[0] = a.v[1]; }
