// EXPECT: valid
// A pointer to a struct is not a struct operand: p + 1 passed to a helper is read by argument-dependent lookup, and
// is not taken for a call of an operator+ the struct does not have (it declares only operator-).
struct V { float x; };
V operator-(V a, V b) { return V{a.x - b.x}; }
float second(device V* q) { return q[0].x; }
kernel void operator_struct_pointer_arithmetic_unchanged(device V* p [[buffer(0)]], device float* o [[buffer(1)]]) {
  o[0] = second(p + 1);
}
