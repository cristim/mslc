// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: an operator[] body that returns through a reference local it only reads; base compiled it.
struct W { float v[4]; thread float& operator[](int i) thread { thread float& t = v[i]; return t; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_reference_local_body(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
