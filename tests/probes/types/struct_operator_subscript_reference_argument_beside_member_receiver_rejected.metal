// EXPECT: error another argument reads or writes the same storage
// Refs #470: the writing operator[] is called on a member of the variable and the copied-in element lies in that
// member; Apple accepts it, mslc diagnoses it.
struct W { float v[4]; thread float& operator[](int i) thread { return v[int(v[1]++) & 3]; } };
struct O { W w; float x; };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_member_receiver_rejected(device float* out [[buffer(0)]]) { O o = {{{1,2,3,4}}, 9}; addTo(o.w.v[1], o.w[2]); out[0] = o.w.v[1]; }
