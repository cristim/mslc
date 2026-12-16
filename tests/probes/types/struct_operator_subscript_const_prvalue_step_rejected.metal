// EXPECT: error is not const, and the object it is called on is const
// Refs #470: Apple: "no viable overloaded operator[] for type 'const S'". The object is a const prvalue.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
const S make() { return S{{1,2,3,4}}; }
kernel void struct_operator_subscript_const_prvalue_step_rejected(device float* out [[buffer(0)]]) { out[0] = make()[1]++; }
