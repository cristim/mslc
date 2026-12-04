// EXPECT: error returns a reference
// Apple accepts (a = b) = c when operator= returns thread S&; mslc returns a copy and refuses rather than mutating the copy.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_ref_chained_lhs_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f}, b{2.0f}, c{3.0f};
  (a = b) = c;
  o[0] = a.x;
}
