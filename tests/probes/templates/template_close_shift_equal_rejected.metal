// EXPECT: error to close
// Refs #535. ">>=" is one token in C++17 and is not split into two closers and "=".
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T held; };
kernel void k(device float* o [[buffer(0)]]) { Box<Box<float>>=Box<Box<float>>(); o[0] = 0; }
