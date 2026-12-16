// EXPECT: error the object is what a call returns by reference
// Refs #470: a write through operator[] on the object a call returns by reference; Apple accepts it, mslc reads the
// returned reference as a copy and diagnoses the write rather than losing it.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
thread S& same(thread S& s) { return s; }
kernel void struct_operator_subscript_write_reference_call_receiver_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; same(a)[1] = 2.0f; out[0] = a.v[1]; }
