// EXPECT: error no matching function for call to "operator[]"
// Refs #470: device receiver is rejected when operator[] has only thread/constant overloads.
struct S {
    float v[4];
    float operator[](int i) const thread { return v[i]; }
    float operator[](int i) const constant { return v[i]; }
};
kernel void struct_operator_subscript_device_overload_rejected(device float* out [[buffer(0)]], device S* d [[buffer(1)]]) {
    out[0] = d[0][0];
}
