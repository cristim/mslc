// EXPECT error (the size in a second list on a template must not be dropped silently)
#include <metal_stdlib>
using namespace metal;
template <typename T> [[kernel]] [[required_threads_per_threadgroup(4, 1, 1)]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template kernel void k(device int*);
