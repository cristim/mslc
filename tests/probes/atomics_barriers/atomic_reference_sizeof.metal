// EXPECT: valid
// MSL 6.16: sizeof of an atomic reference parameter is the atomic's 4, not a pointer's 8.
#include <metal_stdlib>
using namespace metal;
uint f(device atomic_uint& a) { static_assert(sizeof(a) == 4, "size"); return sizeof(a); }
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ o[0] = f(c[1]); }
