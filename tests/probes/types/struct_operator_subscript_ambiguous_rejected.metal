// EXPECT: error call to "operator[]" is ambiguous
// Refs #470: float index converting equally to int and uint is ambiguous.
struct S {
    float v[4];
    float operator[](int i) const { return v[i]; }
    float operator[](uint i) const { return v[i]; }
};
kernel void struct_operator_subscript_ambiguous_rejected(device float* out [[buffer(0)]]) {
    S a = {{1.0f, 2.0f, 3.0f, 4.0f}};
    out[0] = a[0.5f];
}
