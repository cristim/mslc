// EXPECT: valid
// DISASM-MATCH: OpConstant %int 2
//
// Apple takes an ordered value followed by a designator that names the next field.
struct S { float a; int b; };

constant S g = {1.0f, .b = 2};

kernel void k(device float* out [[buffer(0)]]) { out[0] = g.a + float(g.b); }
