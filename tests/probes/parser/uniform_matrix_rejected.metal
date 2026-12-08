// EXPECT: error expected '(' after type "float3x3"
// Apple rejects uniform<float3x3> (an undefined template), so mslc does not read it as a matrix.
#include <metal_stdlib>
using namespace metal;
kernel void uniform_matrix_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	uniform<float3x3> m;
	out[i] = 0.0f;
}
