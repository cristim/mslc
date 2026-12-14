// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void %[0-9]+ %[0-9]+
// Refs #470: a[1] through a non-const operator[] passed to a thread float& parameter: the helper writes the element.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
kernel void struct_operator_subscript_reference_argument(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; mut(a[1]); out[0] = a.v[1]; }
