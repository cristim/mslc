// EXPECT: valid
// A struct with only a non-copy operator=(float) keeps implicit copy for chained assignment and template/auto RHS.
struct F {
  float x;
  void operator=(float v) thread { x = v * 2.0f; }
};
template <typename T>
T id(T x) {
  return x;
}
auto autoCopy(F x) {
  return x;
}
kernel void operator_copy_assignment_implicit_chained_and_template(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  F f1{1.0f}, f2{2.0f}, f3{float(t)};
  f1 = f2 = f3;
  f1 = id(f2);
  f2 = autoCopy(f3);
  f3 = id(3.0f);
  o[t] = f1.x + f2.x + f3.x;
}
