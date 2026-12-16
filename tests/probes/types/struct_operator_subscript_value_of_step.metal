// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// Refs #470: the value of ++ and -- through a non-const thread T& operator[]; the place is named once (the callee is
// inlined), read, stored, and the old or the new value is the result, as on Apple.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_value_of_step(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; float x = a[1]++; float y = --a[2]; out[0] = x + y + a.v[1]; }
