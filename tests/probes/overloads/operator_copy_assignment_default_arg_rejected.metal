// EXPECT: error cannot have a default argument
// Apple rejects a default argument on an overloaded operator=.
struct S {
  float x;
  void operator=(float v = 1.0f) thread { x = v; }
};
kernel void operator_copy_assignment_default_arg_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f};
  a = 2.0f;
  o[0] = a.x;
}
