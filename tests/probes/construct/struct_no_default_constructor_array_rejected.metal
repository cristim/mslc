// EXPECT: error no matching function for call to "N::N": it is called with 0 arguments
// N has no default constructor at all, so its array elements cannot be left to one. Apple: no matching constructor.
#include <metal_stdlib>
using namespace metal;
struct N { float x; explicit N(float v) { x = v; } };
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	N n[2];
	o[i] = n[0].x;
}
