// EXPECT: error assigning an array of "S", which has a user-defined copy operator=, is not lowered yet
// Apple invokes S::operator= per element on array<S, N> assignment; mslc refuses rather than raw-copying.
#include <metal_stdlib>
using namespace metal;
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_std_array_rejected(device float* o [[buffer(0)]]) {
  array<S, 2> a1{S{1.0f}, S{2.0f}};
  array<S, 2> a2{S{3.0f}, S{4.0f}};
  a1 = a2;
  o[0] = a1[0].x;
}
