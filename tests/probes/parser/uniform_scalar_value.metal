// EXPECT: valid
// uniform<T> is a hint that mslc reads as T: a local, a parameter, a return and make_uniform.
#include <metal_stdlib>
#include <metal_uniform>
using namespace metal;
uniform<int> twice(uniform<int> a) { return a + a; }
kernel void uniform_scalar_value(device int* out [[buffer(0)]], constant int& n [[buffer(1)]], uint i [[thread_position_in_grid]])
{
	uniform<int> u = make_uniform(n);
	metal::uniform<float> f = metal::make_uniform(2.0f);
	out[i] = twice(u) + int(f);
}
