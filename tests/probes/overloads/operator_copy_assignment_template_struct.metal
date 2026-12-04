// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+ %[0-9]+
// Template struct with a copy assignment operator=.
template <typename T>
struct Box {
  T x;
  thread Box& operator=(const thread Box& o) thread { x = o.x + T(1); return *this; }
};
kernel void operator_copy_assignment_template_struct(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  Box<float> a{1.0f}, b{float(t)};
  a = b;
  o[t] = a.x;
}
