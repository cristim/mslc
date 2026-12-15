// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const S'". A reference bound through a non-const-only
// operator[] on a const object.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_const_object_reference_local_rejected(device float* out [[buffer(0)]]) { const S a = {{1,2,3,4}}; thread float& x = a[1]; out[0] = x; }
