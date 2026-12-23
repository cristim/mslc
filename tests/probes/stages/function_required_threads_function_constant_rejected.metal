// EXPECT: error attribute "required_threads_per_threadgroup" needs a constant integer argument
// MSL 4.1 section 5.1.3: a function constant has no value when the source is compiled.
#include <metal_stdlib>
using namespace metal;
constant uint width [[function_constant(0)]];
[[required_threads_per_threadgroup(width, 1, 1)]] kernel void k(device uint* d [[buffer(0)]]) { d[0] = 1; }
