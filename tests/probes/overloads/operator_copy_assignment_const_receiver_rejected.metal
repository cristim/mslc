// EXPECT: error is const or in constant memory
// Apple refuses assigning to a const receiver when operator= is non-const.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_const_receiver_rejected(device float* o [[buffer(0)]]) {
  const S a{1.0f};
  S b{2.0f};
  a = b;
  o[0] = a.x;
}
