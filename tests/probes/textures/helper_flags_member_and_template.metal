// EXPECT: valid
// cristim/mslc#514: member functions, function templates and a function returning auto take the index too.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_11[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_12[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_13[^0-9]
// DISASM-MATCH: OpExtInst %v4float %[0-9A-Za-z_]+ Pow
#include <metal_stdlib>
using namespace metal;
struct W {
  float v;
  void put(texture2d<float, access::write> t, uint2 p) const { t.write(float4(v), p); }
};
template <typename Tex> void tput(Tex t, uint2 p) { t.write(float4(0.5), p); }
auto aput(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
kernel void k(texture2d<float, access::write> a [[texture(11)]], texture2d<float, access::write> b [[texture(12)]],
              texture2d<float, access::write> c [[texture(13)]], uint2 p [[thread_position_in_grid]]) {
  W w = { 0.5 };
  w.put(a, p);
  tput(b, p);
  aput(c, p);
}
