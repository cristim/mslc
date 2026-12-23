// Recursion is allowed in constant evaluation: direct, mutual through a prototype, and two calls per level. A
// recursive function whose every call is folded, in a local too, is not emitted.
// DISASM-NOT: OpFunctionCall
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 5040[^0-9]
// DISASM-MATCH: OpConstant %int 610[^0-9]
// DISASM-MATCH: OpTypeArray %int %uint_13(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }
constexpr int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }
constexpr bool isOdd(int n);
constexpr bool isEven(int n) { return n == 0 || isOdd(n - 1); }
constexpr bool isOdd(int n) { return n != 0 && isEven(n - 1); }
static_assert(isEven(10) && !isEven(7), "parity");
constant int A = fact(7);
constant int B = fib(15);
kernel void k(device int* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	int t[isOdd(9) ? 13 : 2] = { 0 };
	constexpr int c = fact(4);
	constexpr int d = fib(10);
	o[0] = t[i % 13] + A + B + c + d;
}
