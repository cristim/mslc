// EXPECT: valid
// DISASM: OpCompositeConstruct %v4float
// A braced return from a fragment or vertex entry point is the entry's return type, as in a helper.
fragment float4 braced_return_vector() { return {1, 2, 3, 4}; }
