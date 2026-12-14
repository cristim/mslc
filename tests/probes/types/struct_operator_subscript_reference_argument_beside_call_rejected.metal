// EXPECT: error another argument reads or writes the same storage
// Refs #470: h(a[1], a[2]) where the operator[] writes the object: a[1] is copied in and out, so the write made by
// the second argument's call would be lost; Apple accepts it, mslc diagnoses it.
struct W { float v[4]; thread float& operator[](int i) thread { v[1] += 10.0f; return v[i]; } };
void h(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_call_rejected(device float* out [[buffer(0)]]) { W a = {{1,2,3,4}}; h(a[1], a[2]); out[0] = a.v[1]; }
