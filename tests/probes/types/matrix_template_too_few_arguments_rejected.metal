// EXPECT: error matrix<T, C, R> takes three template arguments
// Too few arguments.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  matrix<float, 2> m;
  o[0] = 0;
}
