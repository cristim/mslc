// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const S'". A non-const-only operator[] on a const object, passed
// by reference.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
void mut(thread float& x) { x = 9.0f; }
kernel void struct_operator_subscript_const_object_reference_argument_rejected(device float* out [[buffer(0)]]) { const S a = {{1,2,3,4}}; mut(a[1]); out[0] = 1; }
