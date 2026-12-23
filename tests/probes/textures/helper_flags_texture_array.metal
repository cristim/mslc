// EXPECT: valid
// cristim/mslc#514: an element of a texture array passes the array's index plus the element's, constant or picked
// at run time, and a helper that takes the whole array adds its own element to the index it was passed.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_31[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_30[^0-9]
// DISASM-MATCH: OpVectorExtractDynamic
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpIAdd %uint %[0-9A-Za-z_]+ %uint_30[^0-9]
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpIAdd %uint %[0-9A-Za-z_]+ %uint_3[^0-9]
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ $1[^0-9]
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ $2[^0-9]
#include <metal_stdlib>
using namespace metal;
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void fill(array<texture2d<float, access::write>, 4> t, uint i, uint2 p) {
  t[i].write(float4(0.5), p);
  put(t[3], p);
}
kernel void k(array<texture2d<float, access::write>, 4> t [[texture(30)]], uint g [[thread_position_in_grid]]) {
  put(t[1], uint2(g));
  put(t[g % 4], uint2(g));
  fill(t, g % 4, uint2(g));
}
