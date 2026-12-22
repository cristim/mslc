// EXPECT: error dot of a bfloat is not lowered
// MSL 6: not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { o[0] = dot(bfloat3(bfloat(o[0])), bfloat3(bfloat(o[1]))); }
