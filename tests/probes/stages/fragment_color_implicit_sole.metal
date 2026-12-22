// EXPECT: valid
// DISASM-CAPTURE: OpEntryPoint Fragment %[A-Za-z_0-9]+ "f" (%[A-Za-z_0-9]+)
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// MSL 5.2.3.5: with a single colour attachment [[color(m)]] is optional, and the index is 0.
struct O { float4 c; };
fragment O f() { O o; o.c = float4(0.5); return o; }
