// EXPECT: error takes a scalar or a vector of an 8, 16, 32 or 64-bit integer or an 8, 16 or 32-bit floating-point type
// MSL 6.10.3 excludes bool.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_sum(o[t] > 0);
}
