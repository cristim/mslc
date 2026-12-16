// EXPECT: valid
// DISASM-MATCH: OpLoad %int %[0-9]+[^A-Za-z]*%[0-9]+ = OpConvertSToF %float %[0-9]+[^A-Za-z]*OpStore %[0-9]+ %int_1
// Refs #470: a[1] = float(a.touched): the right side is read before the left side's operator[] runs (C++17 and
// Apple), so it sees the count before the callee's own increment. Compared by value in the diffcheck kernel.
struct S { float v[4]; int touched; thread float& operator[](int i) thread { touched += 1; return v[i]; } };
kernel void struct_operator_subscript_write_reads_right_side_first(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}, 0}; a[1] = float(a.touched); out[0] = a.v[1]; }
