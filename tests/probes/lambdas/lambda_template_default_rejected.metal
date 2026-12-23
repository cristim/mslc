// EXPECT: error a lambda in a template's default argument is not lowered
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = [] { return 1; }()> T add(T x) { return x + N; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = add(2u); }
