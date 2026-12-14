// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: a user operator= and operator+= called on what operator[] refers to.
struct I { float val; thread I& operator=(float x) thread { val = x; return *this; } void operator+=(float x) { val += x; } };
struct O { I items[2]; thread I& operator[](int i) thread { return items[i]; } };
kernel void struct_operator_subscript_user_assignment_on_result(device float* out [[buffer(0)]]) { O o = {{{1},{2}}}; o[0] = 4.0f; o[1] += 2.0f; out[0] = o.items[0].val + o.items[1].val; }
