// EXPECT valid: only dead code calls two instances with one signature; the dead code pass is emitted once
#include <metal_stdlib>
using namespace metal;
template <int N> bool present(texture2d<float> t) { return !is_null_texture(t); }
bool viaHelper(texture2d<float> t) { return present<1>(t); }
kernel void k(texture2d<float> a [[texture(3)]], device float* o [[buffer(0)]]) {
  o[0] = 1;
  return;
  o[1] = present<0>(a);
  o[2] = viaHelper(a);
}
