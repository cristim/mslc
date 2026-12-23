// MSL 1.5 (C++17 [dcl.constexpr]): a call of a constexpr function is an array length, at file scope and in a body.
// EXPECT: valid
// DISASM-MATCH: OpTypeArray %int %uint_9(_[0-9]+)?[^0-9]
// DISASM-MATCH: OpTypeArray %int %uint_3(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
constexpr uint bits(uint v) { uint c = 0; while (v) { c += v & 1u; v >>= 1; } return c; }
constant int table[sq(3)] = { 1, 2, 3, 4, 5, 6, 7, 8, 9 };
kernel void k(device int* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	int a[bits(7u)] = { 1, 2, 3 };
	o[0] = a[i % 3] + table[i % 9];
}
