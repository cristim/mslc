// EXPECT: error no matching function for call to "mut"
// Refs #470: a[1] passed by reference to an overloaded function; Apple accepts it, mslc classifies the argument
// as a value while choosing the overload and diagnoses it.
struct S { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
void mut(thread int& x) { x = 9; }
kernel void struct_operator_subscript_reference_argument_overloaded_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; mut(a[1]); out[0] = a.v[1]; }
