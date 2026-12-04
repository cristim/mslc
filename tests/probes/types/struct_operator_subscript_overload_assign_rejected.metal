// EXPECT: error expression is not assignable
// Refs #470: lvalue writes through overloaded operator[] remain rejected until Slice B.
struct S {
    float v[4];
    float operator[](int i) const thread { return v[i]; }
    thread float& operator[](int i) thread { return v[i]; }
};
kernel void struct_operator_subscript_overload_assign_rejected(device float* out [[buffer(0)]]) {
    S a = {{1.0f, 2.0f, 3.0f, 4.0f}};
    a[1] = 5.0f;
    out[0] = a[1];
}
