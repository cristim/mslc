// EXPECT: error is not assigned
// Nothing stands in for a pointer to a type that needs arguments to be made.
#include <metal_stdlib>
using namespace metal;
struct Total { int value; Total(int start): value(start) {} };
struct Counter { thread Total* total; int step; };
static int stepOf(Counter c) { return c.step; }
kernel void k(device int* out [[buffer(0)]]) {
	Counter c;
	c.step = 2;
	out[0] = stepOf(c);
}
