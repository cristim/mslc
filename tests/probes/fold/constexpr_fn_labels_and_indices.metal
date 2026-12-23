// Case labels, enumerators, attribute indices, template arguments, if constexpr and constexpr locals.
// EXPECT: valid
// DISASM-MATCH: OpSwitch %[0-9a-z_]+ %[0-9a-z_]+ 16 %[0-9a-z_]+ 25 %[0-9a-z_]+ 36 %
// DISASM-MATCH: OpConstant %int 640[^0-9]
// DISASM-MATCH: OpTypeArray %int %uint_25(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
enum E { First = sq(8) * 10, Second };
constant int V = Second - 1;
template <int N> int id() { return N; }
kernel void k(device int* o [[buffer(sq(1))]], uint i [[thread_position_in_grid]]) {
	constexpr int five = sq(2) + 1;
	const int six = five + 1;
	int a[sq(five)] = { 1 };
	switch (i) {
		case sq(4): o[0] = a[i % 25]; break;
		case sq(five): o[0] = 2; break;
		case six * six: o[0] = V; break;
		default: break;
	}
	if constexpr (sq(3) == 9) { o[1] = id<sq(six)>(); }
}
