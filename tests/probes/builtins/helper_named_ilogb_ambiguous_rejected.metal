// EXPECT: error also matches the standard library's "ilogb"
// Apple: call to 'ilogb' is ambiguous.
#include <metal_stdlib>
using namespace metal;
int ilogb(float a) { return 3; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = uint(ilogb(4.0f)); }
