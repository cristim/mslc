// EXPECT: error call to "operator[]" is ambiguous
// Refs #470: better "this" vs better index type is ambiguous, matching Apple.
struct S {
    float v[4];
    float operator[](int i) const { return v[i]; }
    float operator[](uint i) { return v[i]; }
};
kernel void struct_operator_subscript_cross_qualifier_ambiguous_rejected(device float* out [[buffer(0)]]) {
    S a = {{1.0f, 2.0f, 3.0f, 4.0f}};
    out[0] = a[0];
}
