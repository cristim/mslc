// EXPECT: error Metal reserves the packed_booln vector types
// Metal 2.2.3: the packed_booln names are reserved.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  packed_vec<bool, 2> v;
  o[0] = 0;
}
