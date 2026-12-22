// EXPECT: valid
// DISASM-MATCH: OpConstant %ulong 12
// DISASM-MATCH: OpConstant %ulong 6
// DISASM-NOT: OpConstant %ulong 16
// DISASM-NOT: OpConstant %ulong 8
//
// T deduced from a packed vector is the packed type, by value and by thread reference.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint size(T x) { return sizeof(T); }
template <typename T> uint sizeByReference(thread const T &x) { return sizeof(x); }
kernel void k(device uint *o [[buffer(0)]], device packed_float3 *p [[buffer(1)]],
	device packed_ushort3 *h [[buffer(2)]]) {
	packed_float3 q = p[0];
	o[0] = size(p[0]);
	o[1] = sizeByReference(q);
	o[2] = size(h[0]);
}
