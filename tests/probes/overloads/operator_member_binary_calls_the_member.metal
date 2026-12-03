// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+ %[0-9]+
// DISASM-NOT: OpFAdd %_struct
// A binary expression on a struct is the call of its member operator function, chained through the results.
struct V { float x; V operator+(V o) const { return V{x + o.x}; } V operator-(V o) const { return V{x - o.x}; } };
kernel void operator_member_binary_calls_the_member(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{1.0}; V b = V{float(t)};
  V c = a + b - a;
  o[t] = (a + b).x + c.x;
}
