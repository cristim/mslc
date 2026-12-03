// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %bool %[0-9]+ %[0-9]+ %[0-9]+
// A comparison operator function returns what it declares, here a bool the conditional branches on.
struct V { float x; bool operator<(V o) const { return x < o.x; } };
kernel void operator_member_comparison_returns_bool(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{1.0}; V b = V{float(t)};
  o[t] = a < b ? 1.0 : 2.0;
}
