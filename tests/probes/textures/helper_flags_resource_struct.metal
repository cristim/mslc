// EXPECT: valid
// cristim/mslc#514: a member of a struct of texture pointers keeps the index of the texture it names, in a helper
// that takes the struct and in one it hands the member to.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_9[^0-9]
// DISASM-MATCH: OpExtInst %v4float %[0-9A-Za-z_]+ Pow
#include <metal_stdlib>
using namespace metal;
struct S { thread texture2d<float, access::write>* t; };
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void both(thread S& s, uint2 p) {
  s.t->write(float4(0.25), p);
  put(*s.t, p);
}
kernel void k(texture2d<float, access::write> a [[texture(9)]], uint2 p [[thread_position_in_grid]]) {
  S s;
  s.t = &a;
  both(s, p);
}
