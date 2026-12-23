// EXPECT: valid
// DISASM: BuiltIn FragDepth
// DISASM-MATCH: OpDecorate %[A-Za-z_0-9]+ Location 0
// MSL 5.2.3.5: a depth output is not a colour attachment, so the one colour field still needs no [[color]].
struct O { float d [[depth(any)]]; float4 c; };
fragment O f() { O o; o.d = 0.5; o.c = float4(0.5); return o; }
