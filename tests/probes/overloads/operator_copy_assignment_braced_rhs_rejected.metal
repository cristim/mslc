// EXPECT: error assigning a braced list to a struct with operator= is not lowered yet
// Apple converts or selects overloads for a = {5.0}; mslc refuses untyped braced lists on operator=.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_braced_rhs_rejected(device float* o [[buffer(0)]]) {
  S a{1.0f};
  a = {5.0f};
  o[0] = a.x;
}
