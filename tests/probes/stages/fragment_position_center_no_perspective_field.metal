// EXPECT: valid
// DISASM: BuiltIn Position
// DISASM: BuiltIn FragCoord
// DISASM-NOT: NoPerspective
// MSL 5.4, in a struct both stages use.
struct V { float4 p [[position, center_no_perspective]]; float a; };
vertex V v() { V o; o.p = float4(0.0); o.a = 1.0; return o; }
fragment float4 f(V i [[stage_in]]) { return i.p * i.a; }
