// EXPECT: error another argument reads or writes the same storage
// Refs #470: the same store in a case that is not taken at run time; Apple accepts it (Apple GPU: out[0] is 8),
// mslc reads the body by its shape and diagnoses it (base compiled this one correctly; listed in known-issues.md).
struct T { float v[4]; float f; thread float& operator[](int i) thread { switch (i) { case 1: f = 1.0f; break; } return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_switch_not_taken_rejected(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}, 5}; addTo(a.f, a[2]); out[0] = a.f; }
