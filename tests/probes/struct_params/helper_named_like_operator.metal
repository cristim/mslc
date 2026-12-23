// EXPECT: valid
// A helper whose name merely contains "operator" is expanded like any other.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };

static void apply_operator(S s) { s.p[0] = 1; }

kernel void k(S s)
{
	apply_operator(s);
}
