// EXPECT: valid
// DISASM-MATCH: OpConstant %ulong 8($|[^0-9])
// DISASM-MATCH: OpConstant %ulong 16($|[^0-9])
// Refs cristim/mslc#548: [expr.sizeof]. The instance is named only by the call, after the function template; each
// static_assert holds the size the instance has in a plain struct of the same members.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; T w; };
template <int N, typename T> ulong size(T x) {
	static_assert(sizeof(T) == N, "size");
	static_assert(alignof(T) == 4, "alignment");
	float a[sizeof(T)];
	a[0] = 1.0f;
	return sizeof(T) + sizeof(x) * ulong(a[0]);
}
kernel void k(device ulong *o [[buffer(0)]])
{ o[0] = size<8>(B<uint>{ 1, 2 }); o[1] = size<16>(B<B<uint>>{}); }
