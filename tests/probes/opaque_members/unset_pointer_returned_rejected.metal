// EXPECT: error is used before it is assigned
// A helper that returns the struct does not assign its pointer.
#include <metal_stdlib>
using namespace metal;
struct Counter { thread int* total; int step; };
static Counter same(Counter c) { return c; }
kernel void k(device int* out [[buffer(0)]]) {
	Counter c;
	c.step = 2;
	Counter d = same(c);
	out[0] = d.step + *d.total;
}
