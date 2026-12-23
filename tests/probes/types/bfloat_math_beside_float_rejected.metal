// EXPECT: error the arguments of isordered have to be all bfloat or none
// MSL 6: not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { o[0] = isordered(a[0], o[1]); }
