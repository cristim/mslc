// EXPECT: error invalid operands to binary expression: no operator+
// Apple: invalid operands to binary expression ('V' and 'V').
struct V { float x; };
V operator-(V a, V b) { return V{a.x - b.x}; }
kernel void operator_struct_without_operator_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{1.0}; V b = V{float(t)};
  o[t] = (a + b).x;
}
