// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a non-const member function called on what operator[] refers to writes that element.
struct I { float val; void add(float d) { val += d; } };
struct O { I items[2]; thread I& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_member_call_on_result(device float* out [[buffer(0)]]) { O o = {{{1},{2}}}; o[0].add(4.0f); out[0] = o.items[0].val; }
