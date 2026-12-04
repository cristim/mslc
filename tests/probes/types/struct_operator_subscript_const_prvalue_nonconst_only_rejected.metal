// EXPECT: error is not const
// Refs #470: calling a non-const operator[] on a const prvalue is rejected, matching Apple.
struct S {
    float v[4];
    float operator[](int i) { return v[i]; }
};
const S makeConst() { return S{{1.0f, 2.0f, 3.0f, 4.0f}}; }
kernel void struct_operator_subscript_const_prvalue_nonconst_only_rejected(device float* out [[buffer(0)]]) {
    out[0] = makeConst()[0];
}
