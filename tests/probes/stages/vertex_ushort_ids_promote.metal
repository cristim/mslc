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
// MSL 1.5 and 3.1 (C++ integral promotion): a ushort [[vertex_id]] or [[instance_id]] is an int in arithmetic.
#include <metal_stdlib>
using namespace metal;
struct Out { float4 position [[position]]; };
vertex Out v(ushort vid [[vertex_id]], ushort iid [[instance_id]])
{
	int a = 100;
	a /= iid - 500;
	Out out;
	out.position = float4(float(vid - 1), float((vid - 5) / 2 + ((iid - 5) >> 1)),
		float(vid - 1 < 0 ? -iid : a), 1.0f);
	return out;
}
