// EXPECT: valid
// DISASM: OpCapability Int16
// DISASM: OpSDiv %int
// DISASM: OpSLessThan
// DISASM: OpShiftRightArithmetic %int
// DISASM: OpSNegate %int
// DISASM: OpConvertSToF
// DISASM-NOT: OpISub %uint
// DISASM-NOT: OpUDiv
// DISASM-NOT: OpULessThan
// DISASM-NOT: OpShiftRightLogical
// DISASM-NOT: OpSNegate %uint
// DISASM-NOT: OpConvertUToF
//
// MSL 1.5 and 3.1 (C++ integral promotion): a ushort built-in is an int in arithmetic, so l - 1 is -1 at l == 0.
// Covers a direct attribute of the workgroup, one of the simdgroup and one mslc derives.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]],
	uint g [[thread_position_in_grid]],
	ushort tl [[thread_index_in_threadgroup]],
	ushort lane [[thread_index_in_simdgroup]],
	ushort ql [[thread_index_in_quadgroup]])
{
	int a = 100;
	a /= tl - 500;
	o[g * 4u] = a;
	o[g * 4u + 1u] = (tl - 5) / 2 + ((tl - 5) >> 1) + (-tl) + (tl - 1 < 0 ? tl - 7 : 0);
	o[g * 4u + 2u] = (lane - 5) / 2 + ((lane - 5) >> 1) + (-lane) + (lane - 1 < 0 ? lane - 7 : 0);
	o[g * 4u + 3u] = (ql - 5) / 2 + ((ql - 5) >> 1) + (-ql) + (ql - 1 < 0 ? ql - 7 : 0);
	f[g] = float(tl - 1) + float(lane - 1) + float(ql - 1);
}
