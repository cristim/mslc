// EXPECT: valid
// A variable named uniform is not the template: "uniform < n >> 1" compares and shifts.
#include <metal_stdlib>
using namespace metal;
kernel void uniform_name_as_variable(device int* out [[buffer(0)]], constant int& n [[buffer(1)]], uint i [[thread_position_in_grid]])
{
	int uniform = int(i);
	out[i] = uniform < n >> 1 ? 1 : 0;
}
