// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
kernel void uniform_unsigned_int(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	uniform<unsigned int> u = make_uniform(i);
	uniform<ushort2> w = make_uniform(ushort2(1, 2));
	ushort2 w2 = w;
	out[i] = u + w2.y;
}
