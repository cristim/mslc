// EXPECT: valid
// cristim/mslc#514: two instances of one template with one signature, the second typed after the first noted the need.
// DISASM-MATCH: OpFunctionCall %bool %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_3[^0-9]
#include <metal_stdlib>
using namespace metal;
template <int N> bool present(texture2d<float> t) { return !is_null_texture(t); }
bool viaHelper(texture2d<float> t) { return present<1>(t); }
kernel void k(texture2d<float> a [[texture(3)]], device float* o [[buffer(0)]]) {
  o[0] = present<0>(a);
  o[1] = viaHelper(a);
}
