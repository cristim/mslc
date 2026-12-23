// C++17 [expr.const]: a constexpr body with loops, break, continue, switch with fallthrough, ++, -- and compound
// assignment is evaluated.
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 1120[^0-9]
// DISASM-MATCH: OpConstant %int 345[^0-9]
// DISASM-MATCH: OpConstant %int 6543[^0-9]
// DISASM-MATCH: OpConstant %int 2718[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int loops(int n) {
	int s = 0;
	for (int i = 0; i < n; ++i) {
		if (i == 3) continue;
		if (i == 8) break;
		s += i;
	}
	int j = n;
	while (j > 0) { j--; s += 1; }
	do { s *= 2; } while (s < 1000);
	return s;
}
constexpr int pick(int v) {
	int r = 0;
	switch (v) {
		case 1: r += 300; [[fallthrough]];
		case 2: r += 40; break;
		case 3: return 1000;
		default: r = 7; break;
	}
	return r + 5;
}
constexpr int steps() {
	int a = 5, b = 0;
	b = a++;
	b = b * 10 + ++a;
	b = b * 10 + a--;
	b = b * 10 + --a;
	b += 769;
	b -= 1;
	return b;
}
constexpr int chained(int x) { int y; int z; y = z = x; y <<= 3; y |= 2; y ^= 1; y %= 1000; y /= 1; return y * 10 + z + 1665; }
constant int A = loops(10);
constant int B = pick(1);
constant int C = steps();
constant int E = chained(383);
kernel void k(device int* o [[buffer(0)]]) { o[0] = A; o[1] = B; o[2] = C; o[3] = E; }
