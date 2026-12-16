// EXPECT: error another argument reads or writes the same storage
// Refs #470: an operator[] body that stores through a reference local bound to the member the copied-in element
// lies in; Apple accepts it, mslc diagnoses it.
struct W { float v[4]; thread float& operator[](int i) thread { thread float& t = v[1]; t += 10.0f; return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_reference_local_write_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
