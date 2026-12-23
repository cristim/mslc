// EXPECT: error a packed vector is not implicitly converted
// Assigning mismatched buffer arrays of packed vectors must fail loudly instead of emitting OpBitcast on OpTypeArray.
#include <metal_stdlib>
using namespace metal;
struct S { array<packed_float3, 2> f; array<packed_half3, 2> h; };
kernel void std_array_packed_mismatch_rejected(device S *p [[buffer(0)]]) {
	p[0].f = p[0].h;
}
