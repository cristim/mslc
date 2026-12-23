// EXPECT: valid
// cristim/mslc#514: an argument buffer member has no Metal index, so a helper that writes it is passed one that no
// flag is read for (2^31), and the write stays unencoded, as it is in the kernel itself.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_2[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_2147483648[^0-9]
// DISASM-MATCH: OpULessThan %bool %[0-9A-Za-z_]+ %uint_128
#include <metal_stdlib>
using namespace metal;
struct A { texture2d<float, access::write> t [[id(0)]]; };
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
kernel void k(constant A& a [[buffer(0)]], texture2d<float, access::write> b [[texture(2)]],
              uint2 p [[thread_position_in_grid]]) {
  put(b, p);
  put(a.t, p);
}
