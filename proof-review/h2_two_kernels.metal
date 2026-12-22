// EXPECT: valid (with and without --mask-grid-size); one NumWorkgroups variable per entry point, each in its own interface only; b has no NumWorkgroups
#include <metal_stdlib>
using namespace metal;
kernel void a(device uint* o [[buffer(0)]], uint n [[threads_per_grid]]) { o[0] = n; }
kernel void b(device uint* o [[buffer(0)]], uint p [[thread_position_in_grid]]) { o[p] = p; }
kernel void c(device uint* o [[buffer(0)]], uint2 g [[threadgroups_per_grid]], ushort2 n [[threads_per_grid]]) { o[0] = n.x + g.y; }
