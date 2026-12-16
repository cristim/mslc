// EXPECT: error another argument reads or writes the same storage
// Refs #470: a case of a switch in the operator[] body stores to the member that is copied in, and the case is
// taken; Apple accepts it (Apple GPU: out[0] is 3), mslc diagnoses it (base gave 7 silently).
struct T { float v[4]; float f; thread float& operator[](int i) thread { switch (i) { case 1: f = 1.0f; break; } return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_switch_taken_rejected(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}, 5}; addTo(a.f, a[1]); out[0] = a.f; }
