// EXPECT: valid
// The pointer is the first declarator; the float after it is not a pointer.
#include <metal_stdlib>
using namespace metal;
kernel void several_declarators_local_pointer_first(device float *o [[buffer(0)]]) {
  float a = 1.0;
  thread float *p = &a, q = 2.0;
  o[0] = *p + q;
}
