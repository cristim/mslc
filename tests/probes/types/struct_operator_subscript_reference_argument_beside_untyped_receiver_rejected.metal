// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body hands a member element to a member function of an auto local, whose type the body
// analysis does not name, so the element counts as written; Apple accepts it (Apple GPU: out[0] is 15), mslc
// diagnoses it (base gave 5 silently).
struct In { float c; void put(thread float& x) const { x += 10.0f; } };
struct W { float v[4]; In in; thread float& operator[](int i) thread { auto t = in; t.put(v[1]); return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_untyped_receiver_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}, {0}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
