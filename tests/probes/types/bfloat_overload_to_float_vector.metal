// EXPECT: valid
// MSL 2.24: a bfloat converts to float only, so beside f(half3) it chooses f(float3) and the call is not ambiguous.
// DISASM-MATCH: OpFunctionParameter %v3float
// DISASM-NOT: OpFunctionParameter %v3half
float f(half3 x) { return x.x; }
float f(float3 x) { return x.y; }
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { o[0] = f(a[0]); }
