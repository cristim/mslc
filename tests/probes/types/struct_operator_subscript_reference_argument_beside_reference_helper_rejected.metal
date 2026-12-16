// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body is one return whose index calls a helper taking a member by reference; Apple
// accepts it, mslc diagnoses it.
int bumpf(thread float& f, int i) { f += 10.0f; return i; }
struct W { float v[4]; thread float& operator[](int i) thread { return v[bumpf(v[1], i)]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_reference_helper_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
