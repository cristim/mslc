// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+ %[0-9]+
// A user operator= is called on assignment (and overloaded by RHS type), while copy initialization keeps the implicit copy.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
  void operator=(float v) thread { x = v * 2.0f; }
};
struct F {
  float x;
  void operator=(float v) thread { x = v + 0.5f; }
};
kernel void operator_copy_assignment_calls_the_member(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  S a{1.0f}, b{float(t)};
  a = b;
  S c = b;
  a = 3.0f;
  F f1{1.0f}, f2{2.0f};
  f1 = f2;
  f1 = 4.0f;
  o[t] = a.x + c.x + f1.x;
}
