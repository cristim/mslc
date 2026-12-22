// EXPECT: valid
// C++17 [dcl.fct]/5: "float4 v[2]" is a pointer to float4 whatever the size says, so v[3] is element 3.
// DISASM-NOT: OpVectorExtractDynamic
// REFLECT: "kind": "Buffer", "metal_index": 1,
constant int n = 2;
kernel void k(constant float4 v[n * 2 - 2] [[buffer(1)]], device float4 *o [[buffer(0)]]) {
	static_assert(sizeof(v) == 8, "a pointer");
	o[0] = v[3];
}
