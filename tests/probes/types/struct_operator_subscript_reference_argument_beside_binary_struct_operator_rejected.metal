// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body applies a binary operator to a struct member, a member operator that writes it,
// and the copied-in place lies in that member; Apple accepts it (Apple GPU: out[0] is 4), mslc diagnoses it (base
// gave 3 silently).
struct K2 { float k; float operator+(float i) { k += 1.0f; return k + i; } };
struct W { float v[4]; K2 kk; thread float& operator[](int i) thread { float x = kk + 1.0f; return v[int(x) & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_binary_struct_operator_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}, {0}}; addTo(w.kk.k, w[2]); out[0] = w.kk.k; }
