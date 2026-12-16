// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body is one return, but its index goes through a member's own operator[], which writes the
// object; Apple accepts it, mslc diagnoses it rather than overwriting that write with the copied-in member.
struct In { int k[4]; float f; thread int& operator[](int i) thread { f += 10.0f; return k[i]; } };
struct W { In in; float v[4]; thread float& operator[](int i) thread { return v[in[i]]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_member_operator_rejected(device float* out [[buffer(0)]]) { W w = {{{0,1,2,3}, 1}, {1,2,3,4}}; addTo(w.in.f, w[2]); out[0] = w.in.f; }
