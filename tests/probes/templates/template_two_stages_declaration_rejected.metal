// EXPECT: error an entry-point template names two stages
// MSL 4.1 section 5.1: a function has one stage.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[vertex]] kernel void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
