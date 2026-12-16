// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body calls a non-const member function of a member, which writes that member, and the
// copied-in place lies in it; Apple accepts it, mslc diagnoses it (base lost the write silently).
struct In { float f; void bump() { f += 10.0f; } };
struct W { In in; float v[4]; thread float& operator[](int i) thread { in.bump(); return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_member_member_call_rejected(device float* out [[buffer(0)]]) { W w = {{1}, {1,2,3,4}}; addTo(w.in.f, w[2]); out[0] = w.in.f; }
