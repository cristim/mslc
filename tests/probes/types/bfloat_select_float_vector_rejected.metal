// EXPECT: error the values of select have to be the same bfloat type, or a bfloat beside a bfloat vector
// MSL 2.24 and 6.5.
kernel void k(device float3* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { o[0] = select(o[1], a[0], bool3(true)); }
