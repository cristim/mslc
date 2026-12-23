// EXPECT: error no matching function for call to "S::S": it is called with 2 arguments
struct S { float x; S(float a) : x(a) {} };
kernel void k(device float *out [[buffer(0)]]) { S s(1.0, 2.0); out[0] = s.x; }
