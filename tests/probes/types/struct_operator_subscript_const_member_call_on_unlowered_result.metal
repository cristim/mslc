// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a const member function called on what an operator[] with a branching return refers to: the body
// cannot be inlined, a value is enough, so the operator stays a call.
struct I { float val; float get() const { return val; } };
struct O { I items[2]; thread I& operator[](int i) thread { if (i > 0) { return items[1]; } return items[0]; } };
kernel void struct_operator_subscript_const_member_call_on_unlowered_result(device float* out [[buffer(0)]]) { O o = {{{1},{2}}}; out[0] = o[0].get(); }
