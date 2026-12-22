// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: nor does it broadcast to a half vector.
kernel void k(device half3* a [[buffer(0)]]) { bfloat x = 1.5bf; half3 h = x; a[0] = h; }
