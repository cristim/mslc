// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const O'". A member function called on what a
// non-const-only operator[] would refer to in a const object.
struct I { float val; void add(float d) { val += d; } };
struct O { I items[2]; thread I& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_const_object_member_call_rejected(device float* out [[buffer(0)]]) { const O o = {{{1},{2}}}; o[0].add(1.0f); out[0] = 1; }
