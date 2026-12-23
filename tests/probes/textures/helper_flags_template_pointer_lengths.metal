// EXPECT: valid
// cristim/mslc#514: an auto template specialised on two array lengths in one entry point.
// DISASM-MATCH: OpULessThan %bool %[0-9A-Za-z_]+ %uint_128
#include <metal_stdlib>
using namespace metal;
template <typename Tex> auto present(Tex t, thread int* p) { return !is_null_texture(t) && p[0] > 0; }
kernel void k(texture2d<float> a [[texture(3)]], device float* o [[buffer(0)]]) {
  int x[2] = { 1, 2 };
  int y[3] = { 1, 2, 3 };
  o[0] = present(a, x);
  o[1] = present(a, y);
}
