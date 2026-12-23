// EXPECT: error matrix<T, C, R> takes a floating-point type, half or float, as T
// Metal 2.3: the element of a matrix is a floating-point type.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  matrix<int, 2, 2> m;
  o[0] = 0;
}
