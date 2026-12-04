// EXPECT: error returns void and has no value
// Apple rejects chaining when operator= returns void.
struct S {
  float x;
  void operator=(const thread S& o) thread { x = o.x + 1.0f; }
};
kernel void operator_copy_assignment_void_chained_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f}, b{2.0f}, c{3.0f};
  a = b = c;
  o[0] = a.x;
}
