// EXPECT: error cannot have a default argument
// Apple rejects a default argument on copy operator= too.
constant float kDefault = 1.0f;
struct S {
  float x;
  void operator=(const thread S& o = S{kDefault}) thread { x = o.x; }
};
kernel void operator_copy_assignment_default_arg_ref_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f}, b{2.0f};
  a = b;
  o[0] = a.x;
}
