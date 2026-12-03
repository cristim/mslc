// EXPECT: error expression is not assignable
// Apple: expression is not assignable. The result of an operator function is a temporary.
struct V { float x; V operator+(V o) const { return V{x + o.x}; } };
kernel void operator_result_is_not_assignable_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{float(t)};
  (a + a).x = 1.0;
  o[t] = a.x;
}
