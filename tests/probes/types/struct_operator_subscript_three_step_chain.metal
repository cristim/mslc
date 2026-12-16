// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// DISASM-MATCH: OpAccessChain %_ptr_Function_float %[0-9]+ %uint_0[0-9_]* %uint_1[0-9_]*[^A-Za-z]*OpStore %[0-9]+ %float_42
// Refs #470: d[1].in.other = x: two members past what the operator[] refers to; the store goes through that place's
// own members (member 0, then member 1).
struct Leaf { float val; float other; };
struct Mid { Leaf in; float pad; };
struct Deep { Mid items[2]; thread Mid& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_three_step_chain(device float* out [[buffer(0)]]) { Deep d = {{{{1,2},0},{{3,4},0}}}; d[1].in.other = 42.0f; out[0] = d.items[1].in.other; }
