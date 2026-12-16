// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const S'". The object is a const member.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
struct W { const S s; };
kernel void struct_operator_subscript_const_member_step_rejected(device float* out [[buffer(0)]]) { W w = {{{1,2,3,4}}}; out[0] = w.s[1]++; }
