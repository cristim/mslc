// EXPECT: error is a binary operator and must take one parameter
// Apple: overloaded 'operator=' must be a binary operator.
struct S {
  float x;
  void operator=(S a, S b) thread {}
};
kernel void operator_copy_assignment_two_params_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0f;
}
