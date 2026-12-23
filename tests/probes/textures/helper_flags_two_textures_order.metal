// EXPECT: valid
// cristim/mslc#514: two flagged parameters after an unflagged one keep their order at the call and in the helper.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_33 %uint_34[^0-9]
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunctionParameter %_ptr_UniformConstant_[0-9A-Za-z_]+[^%]+(%[0-9A-Za-z_]+) = OpFunctionParameter %_ptr_UniformConstant_[0-9A-Za-z_]+[^%]+%[0-9A-Za-z_]+ = OpFunctionParameter %v2uint[^%]+%[0-9A-Za-z_]+ = OpFunctionParameter %float[^%]+(%[0-9A-Za-z_]+) = OpFunctionParameter %uint[^%_0-9A-Za-z]+(%[0-9A-Za-z_]+) = OpFunctionParameter %uint
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9A-Za-z_]+ $1 %[0-9A-Za-z_]+ $3[^0-9]
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9A-Za-z_]+ $2 %[0-9A-Za-z_]+ $4[^0-9]
#include <metal_stdlib>
using namespace metal;
thread texture2d<float, access::write>& same(thread texture2d<float, access::write>& t) { return t; }
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void two(texture2d<float, access::read> s, texture2d<float, access::write> d, texture2d<float, access::write> e, uint2 p, float k = 2.0) {
  thread texture2d<float, access::write>* q = &d;
  put(*q, p);
  put(same(e), p);
  e.write(s.read(p) * k, p);
}
kernel void k(texture2d<float, access::read> s [[texture(0)]], texture2d<float, access::write> d [[texture(33)]],
              texture2d<float, access::write> e [[texture(34)]], uint2 p [[thread_position_in_grid]]) { two(s, d, e, p); }
