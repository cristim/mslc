// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+
// A compound assignment on a struct is the call of its operator function, the result dropped.
struct V { float x; thread V& operator+=(V o) { x += o.x; return *this; } };
kernel void operator_compound_assignment_calls_the_member(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{1.0};
  a += V{float(t)};
  o[t] = a.x;
}
