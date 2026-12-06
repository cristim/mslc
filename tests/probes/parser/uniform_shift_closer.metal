// EXPECT: valid
// "W<uniform<int>>" ends in one ">>" that closes uniform and W, so uniform's half is taken.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct W { T v; };
kernel void uniform_shift_closer(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	W<uniform<int>> w;
	w.v = make_uniform(int(i));
	int r = w.v;
	out[i] = r;
}
