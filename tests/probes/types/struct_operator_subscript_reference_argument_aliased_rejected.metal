// EXPECT: error the two places may overlap
// Refs #470: a[1] through an operator[] is copied in and out of a reference parameter, so a second reference to the
// same object would be overwritten by the stale copy; Apple accepts it, mslc diagnoses it rather than losing a write.
struct S { float v[4]; thread float& operator[](int i) thread { return v[i]; } };
void both(thread float& x, thread float& y) { x += 1.0f; y *= 3.0f; x += y; }
kernel void struct_operator_subscript_reference_argument_aliased_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}}; both(a[1], a[1]); out[0] = a.v[1]; }
