// EXPECT: error it is overloaded
// mslc limit: a helper whose name a function template has is not flattened.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
template <typename T> T get(T x) { return x; }
static float get(S s) { return s.p[0]; }

kernel void k(S s, device float* o [[buffer(1)]])
{
	o[0] = get(s);
}
