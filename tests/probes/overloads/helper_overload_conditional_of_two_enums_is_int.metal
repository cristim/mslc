// EXPECT: valid
// DISASM: %int_11
// DISASM: %ulong_4
// DISASM-NOT: %int_99
// Enumerators of two different uchar enums meet in the usual arithmetic conversions: int, 4 bytes.
#include <metal_stdlib>
using namespace metal;
enum C : uchar { c0, c1 };
enum D : uchar { d0, d1 };
int g(int x) { return 11; }
int g(uchar x) { return 99; }
kernel void k(device int* o [[buffer(0)]]) {
	o[0] = g(o[1] > 0 ? c1 : d1);
	o[2] = int(sizeof(o[1] > 0 ? c1 : d1));
}
