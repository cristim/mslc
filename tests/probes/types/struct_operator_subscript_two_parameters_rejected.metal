// EXPECT: error must take exactly one parameter
// Refs #470: Apple: "overloaded 'operator[]' cannot have more than one parameter before C++2b".
struct T { float v[4]; float operator[](int i, int j) const thread { return v[i + j]; } };
kernel void struct_operator_subscript_two_parameters_rejected(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}}; out[0] = a[1, 1]; }
