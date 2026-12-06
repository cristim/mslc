// EXPECT: valid
// DISASM: OpConstantComposite
// DISASM-MATCH: OpConstant %float 1\.5
//
// A struct constant given in order, as Apple accepts: the fields take the values in declaration order.
struct In { float x; int y; };
struct S { float a; int b; In n; };

constant S gs = {1.5f, 2, {3.0f, 4}};

kernel void k(device float* out [[buffer(0)]]) { out[0] = gs.a + float(gs.b); }
