// EXPECT: error sqrt of a bfloat is not lowered
// MSL 6.6 names half and float only (known-issues.md).
kernel void k(device bfloat3* a [[buffer(0)]], device float3* o [[buffer(1)]]) { o[0] = sqrt(a[0]); }
