// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body is one return, but its index calls a member function that writes the object, so the
// element copied in for the reference parameter would overwrite that write; Apple accepts it, mslc diagnoses it.
struct W { float v[4]; int idx(int i) thread { v[1] += 10.0f; return i; } thread float& operator[](int i) thread { return v[idx(i)]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_member_call_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
