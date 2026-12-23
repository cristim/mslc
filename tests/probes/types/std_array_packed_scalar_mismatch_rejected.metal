// EXPECT: error a packed vector is not implicitly converted
// Assigning a buffer array of packed vectors to a buffer array of scalars must fail loudly instead of emitting OpConvertUToF on OpTypeArray.
#include <metal_stdlib>
using namespace metal;
struct S { array<packed_float3, 2> v; array<float, 2> f; };
kernel void std_array_packed_scalar_mismatch_rejected(device S *p [[buffer(0)]]) {
	p[0].f = p[0].v;
}
