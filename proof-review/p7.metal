// EXPECT valid, o[0] = 4 and not 8: sizeof of an atomic reference parameter
#include <metal_stdlib>
using namespace metal;
uint f(device atomic_uint& a) { return sizeof(a); }
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ o[0] = f(c[1]); }
