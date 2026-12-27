// EXPECT: error is used before it is assigned
// Passing a struct with an unset pointer does not make the pointer usable.
#include <metal_stdlib>
using namespace metal;
struct Counter { thread int* total; int step; };
static int stepOf(Counter c) { return c.step; }
kernel void k(device int* out [[buffer(0)]]) {
	Counter c;
	c.step = 2;
	out[0] = stepOf(c) + *c.total;
}
