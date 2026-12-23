// EXPECT: valid
// Refs #341 and #553: a variable template initialised with "T(1)" is not mistaken for a function.
#include <metal_stdlib>
using namespace metal;
template <typename T> constant T one = T(1);
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = one<float>; }
