// EXPECT: error is a temporary
// Refs #470: what a by-value operator[] returns passed to a thread float& parameter; Apple: "no matching function".
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
kernel void struct_operator_subscript_reference_argument_by_value_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; mut(a[1]); out[0] = a.v[1]; }
