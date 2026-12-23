// EXPECT: error differ in the struct or enum they return
// Refs cristim/mslc#548: the struct a call returns is read by name before the overloads are ranked.
#include <metal_stdlib>
using namespace metal;
struct P { uint x; };
struct Q { uint x; };
struct S {
	P f(uint x) const { return P{ x }; }
	template <typename U> Q f(U x) const { return Q{ uint(x) }; }
};
kernel void k(device uint *o [[buffer(0)]])
{ S s; o[0] = s.f(1.5f).x; }
