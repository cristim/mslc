// A recursive call in an if constexpr condition or in a constexpr vector is folded, so no recursion is emitted.
// EXPECT: valid
// DISASM-NOT: OpFunctionCall
#include <metal_stdlib>
using namespace metal;

constexpr int fac(int n) { return n < 2 ? 1 : n * fac(n - 1); }
kernel void k(device int* o [[buffer(0)]]) {
	if constexpr (fac(3) == 6) { o[2] = 1; }
	constexpr int4 u = int4(fac(3));
	o[0] = u.x;
}
