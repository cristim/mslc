// EXPECT: error a lambda that captures this is not lowered
#include <metal_stdlib>
using namespace metal;
constant float v = 1.0f;
struct S { float v; float run() const { return [] { return v; }(); } };
kernel void k(device float* out [[buffer(0)]]) { S s; s.v = 2.0f; out[0] = s.run(); }
