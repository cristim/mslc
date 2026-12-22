// EXPECT: valid
// DISASM-MATCH: OpConstant %ulong 12
// DISASM-NOT: OpConstant %ulong 16
//
// auto taken by value from a packed vector is the packed type: sizeof is 12, as on Apple, for a buffer
// element, a struct member and a thread local.
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 v; float w; };
kernel void k(device uint *o [[buffer(0)]], device packed_float3 *p [[buffer(1)]], device S *s [[buffer(2)]]) {
	auto f = [](auto x) { return uint(sizeof(x)); };
	packed_float3 q = p[0];
	o[0] = f(p[0]);
	o[1] = f(s[0].v);
	o[2] = f(q);
}
