// EXPECT: error cannot be shadowed
// mslc limit: members are resolved by name, so a local does not take the parameter's.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };

kernel void k(S s)
{
	s.p[0] = 1;
	{ int s = 2; s = 3; }
}
