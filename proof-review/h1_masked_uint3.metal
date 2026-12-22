// EXPECT: valid; run with --mask-grid-size. x,y,z each select with their OWN constant (SpecIds 262144,262145,262146), extract index 0,1,2 and local-size SpecId 0,1,2
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint3 n [[threads_per_grid]]) { o[0] = n.x; o[1] = n.y; o[2] = n.z; }
