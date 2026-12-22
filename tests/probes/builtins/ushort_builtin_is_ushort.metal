// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %ushort
// DISASM-NOT: OpFunctionParameter %uint
//
// MSL 3.1: promotion applies in arithmetic only. sizeof, overload resolution, auto and template deduction on a
// ushort built-in see ushort. tests/diffcheck/kernel/ushort_builtin_promotion.metal checks the values.
#include <metal_stdlib>
using namespace metal;
float pick(ushort) { return 1.0f; }
float pick(uint) { return 2.0f; }
float pick(int) { return 3.0f; }
template<typename T> float width(T x) { return float(sizeof(T)) + float(x); }
kernel void k(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]],
	ushort tl [[thread_index_in_threadgroup]], ushort ql [[thread_index_in_quadgroup]])
{
	auto a = tl;
	auto b = ql;
	o[g] = pick(tl) + pick(ql) + width(tl) + width(ql) + float(sizeof(tl) + sizeof(ql) + sizeof(a) + sizeof(b));
}
