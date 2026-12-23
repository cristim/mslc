// EXPECT: valid
// DISASM: OpTypeInt 8 0
// DISASM: %uchar_200
// DISASM-MATCH: OpIAdd %int %[0-9]+ %int_99
// DISASM-NO-MATCH: OpIAdd %uchar
// An unscoped enum with a fixed underlying type keeps that type; its enumerators are named bare and
// are promoted in arithmetic ([conv.prom] 3), so 200 + 99 is not narrowed to the uchar.
#include <metal_stdlib>
using namespace metal;
enum Mode : uchar { A = 200, B };
kernel void k(device int* out [[buffer(0)]]) {
	Mode m = A;
	out[0] = int(sizeof(m));
	out[1] = A + 99;
	out[2] = int(m) + B;
}
