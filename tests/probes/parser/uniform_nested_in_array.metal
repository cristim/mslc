// EXPECT: valid
// uniform as the element of nested arrays; the closers are ">," each, so nothing is split.
#include <metal_stdlib>
using namespace metal;
kernel void uniform_nested_in_array(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	array<array<uniform<int>, 2>, 2> x = {array<uniform<int>, 2>{1, 2}, array<uniform<int>, 2>{3, 4}};
	out[i] = x[1][0];
}
