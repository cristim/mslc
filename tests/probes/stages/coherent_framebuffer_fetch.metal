// EXPECT: valid
// A framebuffer fetch in a module with coherent device memory.
fragment float4 k(float4 c [[color(0)]], coherent device uint *a [[buffer(0)]]) { a[0] = 1; return c * 2; }
