// A const local is evaluated when a constant expression reads it, with the names as they were where it is
// declared; one that is never read stays a call.
// EXPECT: valid
// DISASM-MATCH: OpTypeArray %int %uint_49(_[0-9]+)?[^0-9]
// DISASM-MATCH: OpSwitch %[0-9a-z_]+ %[0-9a-z_]+ 49 %
// DISASM-MATCH: OpFunctionCall %int
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
kernel void k(device int* o [[buffer(0)]]) {
	const int k = 6;
	const int n = sq(k + 1);
	const int unread = sq(o[1]);
	{
		const int k = 2;
		int a[n];
		a[0] = k;
		switch (o[2]) { case n: o[0] = a[0] + unread; break; }
	}
}
