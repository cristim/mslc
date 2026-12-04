// EXPECT: error call to "operator[]" is ambiguous
// Refs #470: sizeof rejects ambiguous overloaded operator[] calls.
struct S {
    float v[4];
    float operator[](int i) const { return v[i]; }
    float operator[](uint i) const { return v[i]; }
};
kernel void k(device float* out [[buffer(0)]]) {
    S a = S{{1.0f, 2.0f, 3.0f, 4.0f}};
    out[0] = float(sizeof(a[0.5f]));
}
