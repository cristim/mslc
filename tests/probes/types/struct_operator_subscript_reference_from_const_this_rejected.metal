// EXPECT: error expression is not assignable
// Refs #470: Apple: "binding reference of type 'float' to value of type 'const float' drops 'const' qualifier". A
// const operator[] cannot return a non-const reference to a member, so no place is ever reached through a const this.
struct T { float v[4]; thread float& operator[](int i) const thread { return v[i]; } };
kernel void struct_operator_subscript_reference_from_const_this_rejected(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}}; a[1] = 2.0f; out[0] = a.v[1]; }
