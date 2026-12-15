// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a counting operator[] called on a member of the variable, beside a reference to another member of the
// variable: what the call writes is inside the member it is called on. Compared by value in the diffcheck kernel.
struct W { float v[4]; int n; thread float& operator[](int i) thread { n += 1; return v[i & 3]; } };
struct O { W w; float x; };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_member_receiver(device float* out [[buffer(0)]]) { O o = {{{1,2,3,4}, 0}, 9}; addTo(o.x, o.w[2]); out[0] = o.x + float(o.w.n); }
