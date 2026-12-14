// EXPECT: error which a non-const reference cannot bind
// Refs #470: a non-const reference to what a by-value operator[] returns; Apple: "cannot bind to a temporary".
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } };
kernel void struct_operator_subscript_reference_local_by_value_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; thread float& r = a[1]; out[0] = r; }
