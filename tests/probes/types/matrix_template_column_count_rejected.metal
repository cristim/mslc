// EXPECT: error matrix<T, C, R> takes 2, 3 or 4 columns, not 5
// Metal 2.3: C is 2, 3 or 4.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  matrix<float, 5, 2> m;
  o[0] = 0;
}
