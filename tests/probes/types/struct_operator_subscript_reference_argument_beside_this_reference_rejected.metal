// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body stores through a reference local bound to *this, which may be any member; Apple
// accepts it, mslc diagnoses it (base lost the store silently).
struct W { float v[4]; thread float& operator[](int i) thread { thread W& me = *this; me.v[1] += 10.0f; return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_this_reference_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
