// EXPECT: valid
// DISASM: OpConstantNull
//
// An ordered list that stops early leaves the remaining fields zero, and {} is all zero.
struct In { float x; int y; };
struct S { float a; int b; In n; float2 v; };

constant S g4 = {1.0f};
constant S g5 = {};
constant S g6 = {1.0f, 2, {3.0f}, float2(1.0f)};

kernel void k(device float* out [[buffer(0)]]) { out[0] = g4.a + g5.a + g6.v.x; }
