// EXPECT: error cannot have a defaulted parameter
// Refs #470: Apple: "overloaded 'operator[]' cannot have a defaulted parameter before C++2b". mslc accepted it before.
struct T { float v[4]; float operator[](int i = 0) const thread { return v[i]; } };
kernel void struct_operator_subscript_default_parameter_rejected(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}}; out[0] = a[1]; }
