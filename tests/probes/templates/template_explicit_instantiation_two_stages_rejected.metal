// EXPECT: error an explicit template instantiation names two stages
// MSL 4.1 section 5.1: a function has one of kernel, vertex and fragment.
#include <metal_stdlib>
using namespace metal;
template <typename T> kernel void bar(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[vertex]] kernel void bar(device int*);
