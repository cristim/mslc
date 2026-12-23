// EXPECT: valid
// DISASM-MATCH: OpConvertFToS %int
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpFunctionCall %int
//
// Trailing return types on member functions: const, static and a member template, with decltype reading a
// member and a parameter.
#include <metal_stdlib>
using namespace metal;
struct S {
	float v;
	auto whole() const -> int { return v; }
	auto plus(float x) const -> decltype(v + x) { return whole() + x; }
	static auto twice(int x) -> int { return x * 2; }
	template <typename T> auto as(T x) const -> T { return x + T(v); }
};
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s;
	s.v = float(i) * 2.5f;
	out[i] = s.plus(0.25f) + float(S::twice(int(i))) + s.as(1.5f) + float(s.as(2));
}
