// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a switch in the operator[] body that stores to a member other than the one the copied-in place lies
// in. Base compiled it. Apple GPU: out[0] is 14; also compared in the diffcheck kernel.
struct T { float v[4]; float f; thread float& operator[](int i) thread { switch (i) { case 1: f = 1.0f; break; default: f += 2.0f; } return v[i & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_switch_other_member(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}, 5}; addTo(a.v[1], a[1]); addTo(a.v[2], a[7]); out[0] = a.v[1] + a.v[2] + a.f; }
