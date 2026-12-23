// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_12
// DISASM: %int_21
// DISASM: %int_31
// DISASM: %int_42
// DISASM-NOT: %int_99
// [conv.prom] 3 and [over.ics.rank] 4.2: a fixed underlying type beats its promoted type (11, 12), which
// beats every conversion (21); uint is its own promoted type (31). The enum itself beats both (42).
#include <metal_stdlib>
using namespace metal;
enum C : uchar { c0 };
enum S : ushort { s0 };
enum U : uint { u0 };
int f(uchar x) { return 11; }
int f(int x) { return 99; }
int g(int x) { return 99; }
int g(ushort x) { return 12; }
int h(uint x) { return 99; }
int h(int x) { return 21; }
int i(int x) { return 99; }
int i(uint x) { return 31; }
int j(uint x) { return 99; }
int j(U x) { return 42; }
kernel void k(device int* out [[buffer(0)]]) {
	out[0] = f(c0) + g(s0) + h(c0) + i(u0) + j(u0);
}
