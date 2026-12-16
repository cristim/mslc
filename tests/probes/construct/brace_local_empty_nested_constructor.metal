// EXPECT: valid
// DISASM-MATCH: OpConstantNull %_struct_[0-9]+
// The member v has a defaulted default constructor, so Outer{} leaves it zero. Apple accepts it.
struct Inner { float a; Inner() = default; }; struct Outer { Inner v; };
kernel void k(device float* out [[buffer(0)]], constant float* in [[buffer(1)]]) { Outer s {}; out[0] = s.v.a; }
