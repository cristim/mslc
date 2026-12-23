// EXPECT: error exp of a bfloat is not lowered
// Apple: no matching function for a bfloat4 (known-issues.md).
kernel void k(device float4* o [[buffer(0)]], device bfloat4* a [[buffer(1)]]) { o[0] = exp(a[0]); }
