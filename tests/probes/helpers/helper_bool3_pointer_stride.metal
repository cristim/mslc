// EXPECT: valid
// DISASM-MATCH: OpIMul %ulong %[0-9A-Za-z_]+ %ulong_4
// DISASM-NO-MATCH: OpIMul %ulong %[0-9A-Za-z_]+ %ulong_[1235-9]
//
// MSL 4.1 section 2.2: a bool3 has the size and stride of a bool4, so a helper
// steps its bool3 pointer by 4 bytes, at a constant and at a run-time index (#522).
#include <metal_stdlib>
using namespace metal;

static void copy(device bool3* p, uint i) { p[1] = p[i]; }

kernel void helper_bool3_pointer_stride(device bool3* a [[buffer(0)]],
                                        uint i [[thread_position_in_grid]])
{
	copy(a, i);
}
