// EXPECT: error exp of a bfloat is not lowered
// MSL 6.6: a function whose bfloat result would need its own accuracy is not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = exp(a[0]); }
