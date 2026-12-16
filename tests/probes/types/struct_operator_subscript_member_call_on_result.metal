// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_Function_[A-Za-z_0-9]+ %[0-9]+ %uint_0[0-9_]* %[0-9]+
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9]+ %[0-9]+ %float_4[^A-Za-z]*OpLoad %_struct_[0-9]+ %[0-9]+[^A-Za-z]*OpStore $1 %
// Refs #470: a non-const member function called on what operator[] refers to writes that element.
struct I { float val; void add(float d) { val += d; } };
struct O { I items[2]; thread I& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_member_call_on_result(device float* out [[buffer(0)]]) { O o = {{{1},{2}}}; o[0].add(4.0f); out[0] = o.items[0].val; }
