// EXPECT: valid
// cristim/mslc#514: a helper that hands its texture on passes on the Metal index it was passed, through a pointer
// and a reference parameter alike.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_7[^0-9]
// DISASM-MATCH: OpExtInst %v4float %[0-9A-Za-z_]+ Pow
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunctionParameter %uint[^_0-9A-Za-z]
// DISASM-MATCH-CAPTURED: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ $1[^0-9]
#include <metal_stdlib>
using namespace metal;
void inner(thread texture2d<half, access::read_write>& t, uint2 p) { t.write(half4(0.5), p); }
void outer(thread texture2d<half, access::read_write>* t, uint2 p) { inner(*t, p); }
kernel void k(texture2d<half, access::read_write> a [[texture(7)]], uint2 p [[thread_position_in_grid]]) {
  outer(&a, p);
}
