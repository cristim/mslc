// EXPECT: valid
// A binding of a packed_float3 member deduces the packed vector (#537, #540).
// DISASM-MATCH: OpFunctionCall %float
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 p; float w; };
template <typename T> float f(T v) { static_assert(sizeof(T) == 12, "packed"); return v.z; }
kernel void k(device S* s [[buffer(0)]], device float* o [[buffer(1)]]) {
	auto [p, w] = s[0];
	o[0] = f(p) + w;
}
