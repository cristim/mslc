// EXPECT: valid
// A vector is accepted, and so is uniform inside another template whose ">>" closes both.
#include <metal_stdlib>
using namespace metal;
kernel void uniform_vector_and_nesting(device float4* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	uniform<float4> v = make_uniform(float4(1.0f, 2.0f, 3.0f, 4.0f));
	array<uniform<int>, 2> a = {make_uniform(1), make_uniform(2)};
	out[i] = v * float(a[1]);
}
