// EXPECT: valid
// DISASM-MATCH: OpLoad %_arr_uchar_uint_2 %[0-9A-Za-z_]+ Aligned 2
// DISASM-NO-MATCH: OpLoad %v2bool
//
// MSL 4.1 section 4: -> through a pointer value, here a conditional of two bool
// buffers, reads the stored bytes (#522).
#include <metal_stdlib>
using namespace metal;

kernel void helper_bool_pointer_conditional_arrow(const device bool2* a [[buffer(0)]],
                                                  const device bool2* b [[buffer(1)]],
                                                  device uint* o [[buffer(2)]],
                                                  uint i [[thread_position_in_grid]])
{
	o[i] = uint((i > 3u ? a : b)->x);
}
