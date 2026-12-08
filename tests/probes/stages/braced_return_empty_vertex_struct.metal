// EXPECT: valid
// DISASM-NOT: OpUndef
// return {} value-initialises every output member.
struct VOut { float4 position [[position]]; float2 uv; };
vertex VOut braced_return_empty_vertex_struct() { return {}; }
