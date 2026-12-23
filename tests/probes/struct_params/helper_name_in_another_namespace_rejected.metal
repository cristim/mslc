// EXPECT: error it is overloaded
// mslc limit: a helper whose unqualified name another function has is not flattened.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
namespace N { static float get(S s) { return s.p[0]; } }
namespace M { static float get(float x) { return x; } }

kernel void k(S s, device float* o [[buffer(1)]])
{
	o[0] = N::get(s);
}
