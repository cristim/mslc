// EXPECT: error as_type of a bfloat vector is not lowered
// Not lowered (known-issues.md).
kernel void k(device uint* a [[buffer(0)]]) { bfloat2 v = as_type<bfloat2>(a[0]); }
