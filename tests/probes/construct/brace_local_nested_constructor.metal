// EXPECT: valid
// DISASM-MATCH: OpConstantNull %_struct_[0-9]+
// The member v is not in the list: it is value-initialised, which for a defaulted default constructor is zero.
struct Inner { float a; Inner() = default; }; struct Outer { float a; Inner v; };
kernel void k(device float* out [[buffer(0)]], constant float* in [[buffer(1)]]) { Outer s { in[0] }; out[0] = s.a; }
