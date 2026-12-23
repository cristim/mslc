// EXPECT: error is used as a whole
// mslc limit: the struct is flattened to its members, so it is not copied into a local.
#include <metal_stdlib>
using namespace metal;
struct Foo { device float* p; };

kernel void k(Foo f)
{
	Foo g = f;
	g.p[0] = 1;
}
