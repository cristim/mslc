// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a counting operator[] called on an element of an array of structs, beside a reference into the same
// element: the member the copied-in place lies in is named past the element step. Compared by value in the
// diffcheck kernel.
struct W { float v[4]; int n; thread float& operator[](int i) thread { n += 1; return v[i & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_array_element_call(device float* out [[buffer(0)]]) { W ws[2] = {{{1,2,3,4}, 0}, {{5,6,7,8}, 0}}; addTo(ws[0].v[1], ws[0][2]); out[0] = ws[0].v[1] + float(ws[0].n); }
