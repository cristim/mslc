// EXPECT: error packed_vec<T, N> takes two template arguments
// Too few arguments.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  packed_vec<float> v;
  o[0] = 0;
}
