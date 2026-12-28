// EXPECT: valid
// DISASM: OpTypeInt 8 0
// DISASM: %uchar_201
// DISASM-MATCH: OpIAdd %int %[0-9]+ %int_99
// DISASM-NO-MATCH: OpIAdd %uchar
// An enum without a name can fix its underlying type, with a typedef name (MoltenVK's VkFormat) or without one.
// Overload resolution then promotes to that type.
#include <metal_stdlib>
using namespace metal;
typedef enum : uchar { A = 200, B } Mode;
enum : uint32_t { C = 7 };
static int pick(uint) { return 1; }
static int pick(int) { return 2; }
kernel void k(device int* out [[buffer(0)]], constant Mode& mode [[buffer(1)]]) {
	Mode m = mode;
	out[0] = int(sizeof(m));
	out[1] = m + 99;
	out[2] = int(m == B);
	out[3] = pick(C);
	out[4] = pick(m);
}
