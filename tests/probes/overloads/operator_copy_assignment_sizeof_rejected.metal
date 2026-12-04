// EXPECT: error sizeof of this expression is not lowered
// sizeof(a = b) on a struct with operator= is refused rather than guessing sizeof(S) when operator= may return another type.
struct S {
  float x;
  void operator=(const thread S& o) thread { x = o.x; }
};
kernel void operator_copy_assignment_sizeof_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f}, b{2.0f};
  o[0] = float(sizeof(a = b));
}
