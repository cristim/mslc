// EXPECT: valid
// DISASM-MATCH: OpConstantNull %_struct_[0-9]+
// S{} of a struct whose default constructor is "= default" is value-initialised: s.a is zero. Apple accepts it.
struct S { float a; S() = default; };
kernel void k(device float* out [[buffer(0)]], constant float* in [[buffer(1)]]) { S s {}; out[0] = s.a; }
