// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: the operator[] writes a member (a counter, in a statement, a loop and an if) other than the one the
// copied-in element lies in, so the copy back loses nothing. Base compiled these; compared with Apple by value in
// the diffcheck kernel.
struct W { float v[4]; int n;
  thread float& operator[](int i) thread { n += 1; return v[i & 3]; }
  thread float& operator[](uint i) thread { int j = int(i); while (j > 3) { j -= 4; n++; } if (j < 0) { return v[0]; } return v[j]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_other_member_write(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}, 0}; addTo(w.v[1], w[2]); addTo(w.v[2], w[9u]); out[0] = w.v[1] + w.v[2] + float(w.n); }
