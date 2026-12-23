// EXPECT: error a packed bool vector has no storage layout in mslc
// Apple compiles this; mslc has no layout for a packed bool vector.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]]) {
  packed_vec<bool, 2> v;
  o[0] = 0;
}
