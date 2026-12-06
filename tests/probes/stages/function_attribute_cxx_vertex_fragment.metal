// EXPECT: valid
// DISASM: OpEntryPoint Vertex
// DISASM: OpEntryPoint Fragment
[[vertex]] float4 v() { return float4(0); }
[[fragment]] float4 f() { return float4(0); }
