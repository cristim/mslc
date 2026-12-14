// EXPECT: error expression is not assignable
// Refs #470: ++ on what a by-value operator[] returns; Apple: "expression is not assignable".
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } };
kernel void struct_operator_subscript_step_by_value_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; out[0] = ++a[1]; }
