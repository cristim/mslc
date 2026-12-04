// EXPECT: error is const or in constant memory
// Refs #470: calling non-const operator[] on a const struct field is rejected.
struct Inner { float v[2]; float operator[](int i) { return v[i]; } };
struct Outer { const Inner c; };
kernel void k(device float* out [[buffer(0)]]) {
    Outer o = Outer{Inner{{1.0f, 2.0f}}};
    out[0] = o.c[0];
}
