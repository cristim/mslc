// EXPECT: error packed_vec<T, 5> is not lowered: Metal's packed vectors have 2, 3 or 4 components
// Metal 2.2.3: n is 2, 3 or 4.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  packed_vec<float, 5> v;
  o[0] = 0;
}
