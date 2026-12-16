// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: the operator[] body calls a non-const member function on a local copy of a member, which writes the
// local only; base compiled it.
struct In { float f; void bump() { f += 10.0f; } };
struct W { In in; float v[4]; thread float& operator[](int i) thread { In t = in; t.bump(); return v[int(t.f) & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_local_member_call(device float* out [[buffer(0)]]) { W w = {{1}, {1,2,3,4}}; addTo(w.v[1], w[2]); addTo(w.in.f, w[1]); out[0] = w.v[1] + w.in.f; }
