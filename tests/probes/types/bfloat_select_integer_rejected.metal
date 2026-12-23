// EXPECT: error the values of select have to be the same bfloat type, or a bfloat beside a bfloat vector
// MSL 2.24 and 6.5.
kernel void k(device bfloat3* a [[buffer(0)]], device int* n [[buffer(1)]]) { a[0] = select(a[1], n[0], bool3(true)); }
