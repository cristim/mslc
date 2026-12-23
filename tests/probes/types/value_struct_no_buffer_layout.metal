// EXPECT: valid
// DISASM: OpConstant %uint 41
// Structs that mslc has no buffer layout for (arrays of bool or of packed vectors) are still values: passed,
// returned, copied and made by a constructor. clang++ gives 1 0 42.
struct B { bool b[2]; B(uint x) { b[0] = x > 2u; b[1] = false; } };
struct V { packed_float3 v[2]; uint n; };
static B same(B b) { return b; }
static uint count(V v) { return v.n + 1u; }
kernel void value_struct_no_buffer_layout(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	B b(g + 3u);
	B c = same(b);
	V v;
	v.n = 41u;
	V w = g > 7u ? v : v;
	o[0] = c.b[0];
	o[1] = c.b[1];
	o[2] = count(w);
}
