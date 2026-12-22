// EXPECT: error which mslc lowers only in a struct passed to a function by value
// mslc limit: [[buffer(n)]] on a member belongs to a struct passed by value (MSL specification 5.2.1), not to one
// that is read from a buffer.
#include <metal_stdlib>
using namespace metal;
struct Foo { device float* p [[buffer(1)]]; };

kernel void k(constant Foo& f [[buffer(0)]])
{
	f.p[0] = 1;
}
