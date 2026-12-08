// EXPECT: valid
// DISASM: BuiltIn Position
// A braced return of an output struct, with a value-initialised trailing member.
struct VOut { float4 position [[position]]; float2 uv; };
vertex VOut braced_return_struct(uint v [[vertex_id]]) { return {float4(float(v), 0, 0, 1), float2{}}; }
