// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const O'". A user operator= on what a non-const-only
// operator[] would refer to in a const object.
struct I { float val; thread I& operator=(float x) thread { val = x; return *this; } };
struct O { I items[2]; thread I& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_const_object_user_assignment_rejected(device float* out [[buffer(0)]]) { const O o = {{{1},{2}}}; o[0] = 4.0f; out[0] = 1; }
