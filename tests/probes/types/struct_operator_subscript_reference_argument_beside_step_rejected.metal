// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] steps the member the copied-in element lies in, so the copy back would undo the step;
// Apple accepts it, mslc diagnoses it (base lost the step silently).
struct W { float v[4]; thread float& operator[](int i) thread { return v[int(v[1]++) & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_step_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
