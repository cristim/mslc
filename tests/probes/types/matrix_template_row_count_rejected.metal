// EXPECT: error matrix<T, C, R> takes 2, 3 or 4 rows, not 1
// Metal 2.3: R is 2, 3 or 4.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  matrix<float, 2, 1> m;
  o[0] = 0;
}
