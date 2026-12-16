// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: an element passed by reference beside a by-value argument that calls a writing operator[] on another
// object: nothing the call writes is the copied-in element. Compared by value in the diffcheck kernel.
struct W { float v[4]; thread float& operator[](int i) thread { v[1] += 10.0f; return v[i]; } };
void h(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_other_object_call(device float* out [[buffer(0)]]) { W a = {{1,2,3,4}}; W b = a; h(a[1], b[2]); h(a.v[2], b[1]); out[0] = a.v[1] + b.v[1] + a.v[2]; }
